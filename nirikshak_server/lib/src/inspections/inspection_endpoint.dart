import 'dart:math' as math;
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../extraction/label_extractor.dart';
import '../generated/protocol.dart';
import '../officers/officer_access.dart';
import '../rules/rule_engine.dart';

/// Photo upload, label read, officer confirmation and rule evaluation.
class InspectionEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  static const storageId = 'public';
  static const maxImageBytes = 2 * 1024 * 1024;
  static const maxMultiImageBytes = 4 * 1024 * 1024;
  static const maxPhotosPerInspection = 6;
  static const liveChannel = 'insp:all';

  /// Highest raw risk: every inspection flagged today (1.0) plus repeat (0.2).
  static const maxRawRisk = 1.2;

  Future<UploadTicket> requestUpload(Session session, int storeId) async {
    final officer = await OfficerAccess.current(session);
    final store = await _storeInDistrict(session, storeId, officer);
    final now = DateTime.now().toUtc();
    final path =
        'inspections/${store.id}/${now.millisecondsSinceEpoch}-${math.Random.secure().nextInt(1 << 32)}.jpg';
    final insp = await Inspection.db.insertRow(
      session,
      Inspection(
        officerId: officer.id!,
        storeId: store.id!,
        imagePath: path,
        status: InspectionStatus.uploaded,
        createdAt: now,
      ),
    );
    final description = await session.storage.createUploadDescription(
      storageId: storageId,
      path: path,
      options: const UploadOptions(preventOverwrite: true),
    );
    return UploadTicket(
      inspectionId: insp.id!,
      path: path,
      uploadDescription: description,
    );
  }

  /// Verifies the upload and has Claude read the label. Never throws on a
  /// failed read: the inspection comes back as extractionFailed so the
  /// officer can enter the fields by hand.
  Future<Inspection> finalizeUpload(Session session, int inspectionId) async {
    final officer = await OfficerAccess.current(session);
    var insp = await _own(session, inspectionId, officer);
    if (insp.status == InspectionStatus.evaluated) {
      throw StateError('Inspection already evaluated');
    }
    if (insp.status == InspectionStatus.extracted) return insp;

    final ok = await session.storage.verifyUpload(
      storageId: storageId,
      path: insp.imagePath,
    );
    // verifyUpload confirms a FileUploader upload; a file already in
    // storage (stored server-side) is accepted too.
    if (!ok &&
        !await session.storage.fileExists(
          storageId: storageId,
          path: insp.imagePath,
        )) {
      throw StateError('Photo not uploaded');
    }
    final data = await session.storage.retrieveFile(
      storageId: storageId,
      path: insp.imagePath,
    );
    if (data.lengthInBytes > maxImageBytes) {
      throw StateError('Photo larger than 2 MB');
    }
    final url = await session.storage.publicDownloadUrl(
      storageId: storageId,
      path: insp.imagePath,
    );
    insp = insp.copyWith(
      imageUrl: url.toString(),
      promptVersion: promptVersion,
    );

    try {
      final x = await _extractor(session).extract(
        Uint8List.sublistView(data),
      );
      insp = insp.copyWith(
        status: InspectionStatus.extracted,
        labelFields: _toLabelFields(x.fields),
        stickers: [
          for (final s in x.stickers)
            StickerObs(
              coversField: s['covers_field'] as String,
              stickerText: s['sticker_text'] as String,
              stickerMrp: s['sticker_mrp'] as String,
              underlyingMrp: s['underlying_mrp'] as String,
              originalVisible: s['original_visible'] as bool,
            ),
        ],
        imageUsable: x.imageUsable,
        imageIssue: x.imageIssue,
        packFullyVisible: x.packFullyVisible,
        categoryGuess: x.categoryGuess,
        rawExtractionJson: x.rawJson,
        extractionMs: x.elapsedMs,
      );
    } on ExtractionException catch (e) {
      session.log(
        'Extraction failed for $inspectionId: ${e.message}',
        level: LogLevel.warning,
      );
      insp = insp.copyWith(status: InspectionStatus.extractionFailed);
    }
    return Inspection.db.updateRow(session, insp);
  }

  /// Uploads 1..6 photos of the same pack, stores every photo as an
  /// [InspectionPhoto], and runs one multi-image extraction call.
  ///
  /// When [inspectionId] is provided ("Capture more"), the new photos are
  /// appended to that existing inspection, ALL photos for the inspection are
  /// re-sent together to Gemini/Claude, and officer-verified fields are kept.
  Future<Inspection> extractPhotos(
    Session session,
    int storeId,
    List<ByteData> images,
    List<PhotoSurface> surfaces,
    List<PhotoKind> kinds, {
    int? inspectionId,
    InspectionContext? context,
  }) async {
    final officer = await OfficerAccess.current(session);
    final store = await _storeInDistrict(session, storeId, officer);
    if (images.isEmpty) {
      throw ArgumentError('At least 1 photo is required');
    }
    if (surfaces.length != images.length || kinds.length != images.length) {
      throw ArgumentError('surfaces and kinds must match images length');
    }
    for (final img in images) {
      if (img.lengthInBytes > maxMultiImageBytes) {
        throw ArgumentError('Each photo must be 4 MB or smaller');
      }
    }

    final now = DateTime.now().toUtc();
    Inspection insp;
    List<InspectionPhoto> existingPhotos = const [];

    if (inspectionId != null) {
      insp = await _own(session, inspectionId, officer);
      existingPhotos = await InspectionPhoto.db.find(
        session,
        where: (t) => t.inspectionId.equals(inspectionId),
        orderBy: (t) => t.photoIndex,
      );
      if (existingPhotos.length + images.length > maxPhotosPerInspection) {
        throw ArgumentError(
          'At most $maxPhotosPerInspection photos per inspection',
        );
      }
    } else {
      if (images.length > maxPhotosPerInspection) {
        throw ArgumentError(
          'At most $maxPhotosPerInspection photos per inspection',
        );
      }
      final firstPath =
          'inspections/${store.id}/${now.millisecondsSinceEpoch}-0-${math.Random.secure().nextInt(1 << 32)}.jpg';
      insp = await Inspection.db.insertRow(
        session,
        Inspection(
          officerId: officer.id!,
          storeId: store.id!,
          imagePath: firstPath,
          status: InspectionStatus.uploaded,
          commodity: context?.commodity,
          premises: context?.premises,
          importStatus: context?.importStatus,
          locationText: context?.locationText,
          ordinaryRetailPackage: context?.ordinaryRetailPackage,
          packedBeforeSale: context?.packedBeforeSale,
          manufacturerPackerSame: context?.manufacturerPackerSame,
          packageShape: context?.packageShape,
          createdAt: now,
        ),
      );
    }

    final startIndex = existingPhotos.length;
    final addedPhotos = <InspectionPhoto>[];
    for (var i = 0; i < images.length; i++) {
      final idx = startIndex + i;
      final path = (inspectionId == null && i == 0)
          ? insp.imagePath
          : 'inspections/${store.id}/${now.millisecondsSinceEpoch}-$idx-${math.Random.secure().nextInt(1 << 32)}.jpg';
      await session.storage.storeFile(
        storageId: storageId,
        path: path,
        byteData: images[i],
      );
      final url = await session.storage.publicDownloadUrl(
        storageId: storageId,
        path: path,
      );
      final photo = await InspectionPhoto.db.insertRow(
        session,
        InspectionPhoto(
          inspectionId: insp.id!,
          surface: surfaces[i],
          kind: kinds[i],
          imagePath: path,
          imageUrl: url.toString(),
          photoIndex: idx,
          createdAt: now,
        ),
      );
      addedPhotos.add(photo);
    }

    final allPhotos = [...existingPhotos, ...addedPhotos];
    final labelImages = <LabelImage>[];
    for (final p in existingPhotos) {
      final data = await session.storage.retrieveFile(
        storageId: storageId,
        path: p.imagePath,
      );
      labelImages.add(
        LabelImage(
          bytes: Uint8List.sublistView(data),
          surface: p.surface.name,
          kind: p.kind.name,
        ),
      );
    }
    for (var i = 0; i < images.length; i++) {
      labelImages.add(
        LabelImage(
          bytes: Uint8List.sublistView(images[i]),
          surface: surfaces[i].name,
          kind: kinds[i].name,
        ),
      );
    }

    final prevVerified = {
      for (final f in insp.labelFields ?? const <LabelField>[])
        if (f.officerVerified) f.key: f,
    };

    insp = insp.copyWith(
      imageUrl: allPhotos.first.imageUrl,
      promptVersion: promptVersion,
      commodity: context?.commodity ?? insp.commodity,
      premises: context?.premises ?? insp.premises,
      importStatus: context?.importStatus ?? insp.importStatus,
      locationText: context?.locationText ?? insp.locationText,
      ordinaryRetailPackage:
          context?.ordinaryRetailPackage ?? insp.ordinaryRetailPackage,
      packedBeforeSale: context?.packedBeforeSale ?? insp.packedBeforeSale,
      manufacturerPackerSame:
          context?.manufacturerPackerSame ?? insp.manufacturerPackerSame,
      packageShape: context?.packageShape ?? insp.packageShape,
    );

    try {
      final x = await _extractor(session).extractMultiple(labelImages);
      final extracted = _toLabelFields(x.fields);
      final merged = [
        for (final f in extracted) prevVerified[f.key] ?? f,
      ];
      insp = insp.copyWith(
        status: InspectionStatus.extracted,
        labelFields: merged,
        stickers: [
          for (final s in x.stickers)
            StickerObs(
              coversField: s['covers_field'] as String,
              stickerText: s['sticker_text'] as String,
              stickerMrp: s['sticker_mrp'] as String,
              underlyingMrp: s['underlying_mrp'] as String,
              originalVisible: s['original_visible'] as bool,
            ),
        ],
        imageUsable: x.imageUsable,
        imageIssue: x.imageIssue,
        packFullyVisible: x.packFullyVisible,
        categoryGuess: x.categoryGuess,
        rawExtractionJson: x.rawJson,
        extractionMs: x.elapsedMs,
      );
    } on ExtractionException catch (e) {
      session.log(
        'Multi-photo extraction failed for ${insp.id} '
        '(${labelImages.length} photos): ${e.message}',
        level: LogLevel.warning,
      );
      insp = insp.copyWith(status: InspectionStatus.extractionFailed);
    }
    return Inspection.db.updateRow(session, insp);
  }

  /// Returns all stored photos for [inspectionId] ordered by [photoIndex].
  Future<List<InspectionPhoto>> photos(
    Session session,
    int inspectionId,
  ) async {
    final officer = await OfficerAccess.current(session);
    final insp = await Inspection.db.findById(session, inspectionId);
    if (insp == null) throw StateError('Inspection not found');
    await _storeInDistrict(session, insp.storeId, officer);
    return InspectionPhoto.db.find(
      session,
      where: (t) => t.inspectionId.equals(inspectionId),
      orderBy: (t) => t.photoIndex,
    );
  }

  Future<InspectionResult> confirmAndEvaluate(
    Session session,
    int inspectionId,
    List<LabelField> confirmed,
    double? measuredNetQty, {
    InspectionContext? context,
  }) async {
    final officer = await OfficerAccess.current(session);
    final insp = await _own(session, inspectionId, officer);
    if (insp.status == InspectionStatus.uploaded) {
      throw StateError('Finalize the upload first');
    }
    if (insp.status == InspectionStatus.evaluated) {
      throw StateError('Inspection already evaluated');
    }
    if (measuredNetQty != null && !(measuredNetQty > 0)) {
      throw ArgumentError('measuredNetQty must be > 0');
    }
    final fields = _normalise(confirmed);

    final ruleSet = await RuleSet.db.findFirstRow(
      session,
      where: (t) => t.active.equals(true),
      include: RuleSet.include(rules: RuleDef.includeList()),
    );
    if (ruleSet == null) throw StateError('No active rule set');

    final gtin = fields
        .where((f) => f.key == 'gtin' && f.status == FieldStatus.found)
        .map((f) => f.value.replaceAll(RegExp(r'\D'), ''))
        .firstOrNull;
    final product = gtin == null || gtin.isEmpty
        ? null
        : await Product.db.findFirstRow(
            session,
            where: (t) => t.gtin.equals(gtin),
          );

    final effectiveImport = context?.importStatus ?? insp.importStatus;
    final effectiveRetail =
        context?.ordinaryRetailPackage ?? insp.ordinaryRetailPackage;
    final effectivePacked = context?.packedBeforeSale ?? insp.packedBeforeSale;
    final effectiveMfgPacker =
        context?.manufacturerPackerSame ?? insp.manufacturerPackerSame;
    final effectiveCommodity = context?.commodity ?? insp.commodity;
    final effectivePremises = context?.premises ?? insp.premises;
    final effectiveLocation = context?.locationText ?? insp.locationText;
    final effectiveShape = context?.packageShape ?? insp.packageShape;

    final now = DateTime.now().toUtc();
    final results = const RuleEngine().evaluate(
      [
        for (final f in fields)
          FieldReading(
            key: f.key,
            status: f.status.name,
            value: f.value,
            confidence: f.confidence,
            evidence: f.evidence,
            source: f.source,
            officerVerified: f.officerVerified,
          ),
      ],
      [
        for (final s in insp.stickers ?? const <StickerObs>[])
          StickerReading(
            coversField: s.coversField,
            stickerMrp: s.stickerMrp,
            underlyingMrp: s.underlyingMrp,
            originalVisible: s.originalVisible,
          ),
      ],
      PackContext(
        imageUsable: insp.imageUsable ?? true,
        packFullyVisible: insp.packFullyVisible ?? false,
        categoryGuess: insp.categoryGuess ?? 'other',
        measuredNetQty: measuredNetQty,
        commodity: effectiveCommodity?.name,
        premises: effectivePremises?.name,
        importStatus: effectiveImport?.name,
        ordinaryRetailPackage: effectiveRetail,
        packedBeforeSale: effectivePacked?.name,
        manufacturerPackerSame: effectiveMfgPacker?.name,
        packageShape: effectiveShape,
        product: product == null
            ? null
            : ProductRef(
                gtin: product.gtin,
                declaredNetQty: product.declaredNetQty,
                referenceMrp: product.referenceMrp,
              ),
        now: now,
      ),
      [
        for (final r in ruleSet.rules ?? const <RuleDef>[])
          RuleSpec.fromJson(
            r.code,
            r.title,
            r.legalRef,
            r.paramsJson,
            enabled: r.enabled,
          ),
      ],
    );
    final outcome = Outcome.values.byName(RuleEngine.overall(results).name);

    late Inspection saved;
    late Store store;
    late List<Finding> findings;
    await session.db.transaction((tx) async {
      await Finding.db.deleteWhere(
        session,
        where: (t) => t.inspectionId.equals(inspectionId),
        transaction: tx,
      );
      findings = await Finding.db.insert(session, [
        for (final r in results)
          Finding(
            inspectionId: inspectionId,
            ruleCode: r.code,
            title: r.title,
            legalRef: r.legalRef,
            outcome: Outcome.values.byName(r.outcome.name),
            message: r.message,
            evidenceText: r.evidenceText,
            retakeHint: r.retakeHint,
            advisory: r.advisory,
            coverage: CoverageStatus.values.byName(r.coverage.name),
          ),
      ], transaction: tx);
      saved = await Inspection.db.updateRow(
        session,
        insp.copyWith(
          labelFields: fields,
          measuredNetQty: measuredNetQty,
          commodity: effectiveCommodity,
          premises: effectivePremises,
          importStatus: effectiveImport,
          locationText: effectiveLocation,
          ordinaryRetailPackage: effectiveRetail,
          packedBeforeSale: effectivePacked,
          manufacturerPackerSame: effectiveMfgPacker,
          packageShape: effectiveShape,
          productId: product?.id,
          gtin: gtin,
          outcome: outcome,
          ruleSetVersion: ruleSet.version,
          status: InspectionStatus.evaluated,
        ),
        transaction: tx,
      );
      store = await _refreshStoreRisk(session, insp.storeId, now, tx);
    });

    final savedPhotos = await InspectionPhoto.db.find(
      session,
      where: (t) => t.inspectionId.equals(inspectionId),
      orderBy: (t) => t.photoIndex,
    );

    await session.messages.postMessage(
      liveChannel,
      InspectionEvent(
        inspectionId: inspectionId,
        storeId: store.id!,
        storeName: store.name,
        officerName: officer.name,
        outcome: outcome,
        flaggedRuleCodes: _flagged(findings),
        imageUrl: saved.imageUrl,
        storeRiskScore: store.riskScore,
        ruleSetVersion: ruleSet.version,
        createdAt: saved.createdAt,
      ),
    );
    return InspectionResult(
      inspection: saved,
      store: store,
      findings: findings,
      photos: savedPhotos,
    );
  }

  Future<InspectionResult> get(Session session, int inspectionId) async {
    final officer = await OfficerAccess.current(session);
    final insp = await Inspection.db.findById(session, inspectionId);
    if (insp == null) throw StateError('Inspection not found');
    final store = await _storeInDistrict(session, insp.storeId, officer);
    final findings = await Finding.db.find(
      session,
      where: (t) => t.inspectionId.equals(inspectionId),
      orderBy: (t) => t.id,
    );
    final savedPhotos = await InspectionPhoto.db.find(
      session,
      where: (t) => t.inspectionId.equals(inspectionId),
      orderBy: (t) => t.photoIndex,
    );
    return InspectionResult(
      inspection: insp,
      store: store,
      findings: findings,
      photos: savedPhotos,
    );
  }

  /// Evaluated inspections in the officer's district, newest first.
  Future<List<InspectionEvent>> gallery(
    Session session,
    int? storeId,
    Outcome? outcome,
    int limit,
    int offset,
  ) async {
    final officer = await OfficerAccess.current(session);
    final stores = {
      for (final s in await Store.db.find(
        session,
        where: (t) => t.district.equals(officer.district),
      ))
        s.id!: s,
    };
    final ids = storeId == null
        ? stores.keys.toSet()
        : (stores.containsKey(storeId) ? {storeId} : <int>{});
    if (ids.isEmpty) return const [];

    final rows = await Inspection.db.find(
      session,
      where: (t) {
        var w =
            t.storeId.inSet(ids) & t.status.equals(InspectionStatus.evaluated);
        if (outcome != null) w = w & t.outcome.equals(outcome);
        return w;
      },
      orderByList: (t) => [
        t.createdAt.desc(),
        t.id.desc(),
      ],
      limit: limit.clamp(1, 50),
      offset: math.max(0, offset),
    );
    if (rows.isEmpty) return const [];

    final officers = {
      for (final o in await Officer.db.find(
        session,
        where: (t) => t.id.inSet(rows.map((r) => r.officerId).toSet()),
      ))
        o.id!: o.name,
    };
    final byInsp = <int, List<Finding>>{};
    for (final f in await Finding.db.find(
      session,
      where: (t) => t.inspectionId.inSet(rows.map((r) => r.id!).toSet()),
    )) {
      byInsp.putIfAbsent(f.inspectionId, () => []).add(f);
    }
    return [
      for (final r in rows)
        InspectionEvent(
          inspectionId: r.id!,
          storeId: r.storeId,
          storeName: stores[r.storeId]!.name,
          officerName: officers[r.officerId] ?? 'Officer',
          outcome: r.outcome ?? Outcome.notApplicable,
          flaggedRuleCodes: _flagged(byInsp[r.id] ?? const []),
          imageUrl: r.imageUrl,
          storeRiskScore: stores[r.storeId]!.riskScore,
          ruleSetVersion: r.ruleSetVersion ?? 0,
          createdAt: r.createdAt,
        ),
    ];
  }

  // ---------------------------------------------------------------------------

  LabelExtractor _extractor(Session session) {
    final o = LabelExtractor.override;
    if (o != null) return o;
    final groq = session.passwords['groqApiKey'];
    if (groq != null && groq.isNotEmpty) {
      final m = session.passwords['groqModel'];
      return OpenRouterLabelExtractor.groq(
        groq,
        model: (m == null || m.isEmpty) ? null : m,
      );
    }
    final mistral = session.passwords['mistralApiKey'];
    if (mistral != null && mistral.isNotEmpty) {
      final m = session.passwords['mistralModel'];
      return OpenRouterLabelExtractor.mistral(
        mistral,
        model: (m == null || m.isEmpty) ? null : m,
      );
    }
    // xAI (Grok) next, then OpenRouter, Gemini, Claude: first key that is set.
    final xai = session.passwords['xaiApiKey'];
    if (xai != null && xai.isNotEmpty) {
      final m = session.passwords['xaiModel'];
      return OpenRouterLabelExtractor.xai(
        xai,
        model: (m == null || m.isEmpty) ? null : m,
      );
    }
    final openRouter = session.passwords['openRouterApiKey'];
    if (openRouter != null && openRouter.isNotEmpty) {
      final model = session.passwords['openRouterModel'];
      return OpenRouterLabelExtractor(
        openRouter,
        model: (model == null || model.isEmpty)
            ? OpenRouterLabelExtractor.defaultModel
            : model,
      );
    }
    final gemini = session.passwords['geminiApiKey'];
    if (gemini != null && gemini.isNotEmpty) {
      return GeminiLabelExtractor(gemini);
    }
    final claude = session.passwords['anthropicApiKey'];
    if (claude != null && claude.isNotEmpty) {
      return ClaudeLabelExtractor(claude);
    }
    // Weakest vision reader: last resort only.
    final cohere = session.passwords['cohereApiKey'];
    if (cohere != null && cohere.isNotEmpty) {
      final m = session.passwords['cohereModel'];
      return OpenRouterLabelExtractor.cohere(
        cohere,
        model: (m == null || m.isEmpty) ? null : m,
      );
    }
    throw ExtractionException(
      'No AI key set (cohereApiKey / groqApiKey / mistralApiKey / xaiApiKey / openRouterApiKey / geminiApiKey)',
    );
  }

  Future<Store> _storeInDistrict(
    Session session,
    int storeId,
    Officer officer,
  ) async {
    final store = await Store.db.findById(session, storeId);
    if (store == null || store.district != officer.district) {
      throw StateError('Store not found');
    }
    return store;
  }

  Future<Inspection> _own(Session session, int id, Officer officer) async {
    final insp = await Inspection.db.findById(session, id);
    if (insp == null || insp.officerId != officer.id) {
      throw StateError('Inspection not found');
    }
    return insp;
  }

  /// Keeps one entry per known key, in the canonical order; fills gaps as
  /// unreadable so a missing field can never read as compliant.
  static List<LabelField> _normalise(List<LabelField> input) {
    final byKey = {for (final f in input) f.key: f};
    return [
      for (final k in labelFieldKeys)
        byKey[k]?.copyWith(confidence: byKey[k]!.confidence.clamp(0.0, 1.0)) ??
            LabelField(
              key: k,
              status: FieldStatus.unreadable,
              value: '',
              confidence: 0,
              evidence: '',
              source: 'unknown',
              officerVerified: false,
            ),
    ];
  }

  static List<LabelField> _toLabelFields(List<Map<String, dynamic>> raw) =>
      _normalise([
        for (final f in raw)
          LabelField(
            key: f['key'] as String,
            status: FieldStatus.values.byName(f['status'] as String),
            value: f['value'] as String,
            confidence: (f['confidence'] as num).toDouble(),
            evidence: f['evidence'] as String,
            source: f['source'] as String,
            officerVerified: false,
            photoIndex: (f['photo_index'] as num?)?.toInt(),
          ),
      ]);

  static List<String> _flagged(List<Finding> findings) => [
    for (final f in findings)
      if (f.outcome == Outcome.potentialNonCompliance ||
          f.outcome == Outcome.evidenceNeeded)
        f.ruleCode,
  ];

  /// raw = Σ(w·e^(−age/30)) / n + 0.2·repeat, with w = 1.0 for potential
  /// non-compliance, 0.3 for evidence needed; repeat = 1 when any rule was
  /// flagged as potential non-compliance on two or more inspections.
  /// raw tops out at 1.2, so riskScore = raw / 1.2 × 10 puts it on the
  /// 0–10 scale the app's colours use (amber from 3, red from 6).
  Future<Store> _refreshStoreRisk(
    Session session,
    int storeId,
    DateTime now,
    Transaction tx,
  ) async {
    final insps = await Inspection.db.find(
      session,
      where: (t) =>
          t.storeId.equals(storeId) &
          t.status.equals(InspectionStatus.evaluated),
      transaction: tx,
    );
    final pnc = await Finding.db.find(
      session,
      where: (t) =>
          t.inspectionId.inSet(insps.map((i) => i.id!).toSet()) &
          t.outcome.equals(Outcome.potentialNonCompliance),
      transaction: tx,
    );
    final perRule = <String, Set<int>>{};
    for (final f in pnc) {
      perRule.putIfAbsent(f.ruleCode, () => {}).add(f.inspectionId);
    }
    final repeat = perRule.values.any((s) => s.length >= 2) ? 1 : 0;

    var sum = 0.0;
    var flagged = 0;
    for (final i in insps) {
      final w = switch (i.outcome) {
        Outcome.potentialNonCompliance => 1.0,
        Outcome.evidenceNeeded => 0.3,
        _ => 0.0,
      };
      if (w > 0) flagged++;
      final age = now.difference(i.createdAt).inHours / 24;
      sum += w * math.exp(-age / 30);
    }
    final n = insps.length;
    final raw = n == 0 ? 0.0 : sum / n + 0.2 * repeat;
    final risk = (raw / maxRawRisk * 10).clamp(0.0, 10.0);

    final store = (await Store.db.findById(session, storeId, transaction: tx))!;
    return Store.db.updateRow(
      session,
      store.copyWith(
        riskScore: double.parse(risk.toStringAsFixed(2)),
        inspectionCount: n,
        flaggedCount: flagged,
        lastInspectedAt: now,
      ),
      transaction: tx,
    );
  }
}
