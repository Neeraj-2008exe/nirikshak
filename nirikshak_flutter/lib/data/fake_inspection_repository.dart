import 'dart:async';
import 'dart:typed_data';

import 'package:nirikshak_client/nirikshak_client.dart';

import 'inspection_repository.dart';

/// Deterministic in-memory [InspectionRepository] with realistic Indian data.
///
/// Cycles through three canned scenarios based on upload count:
/// 0. Compliant 500 g biscuit pack -> [Outcome.passed].
/// 1. ₹55 sticker over printed ₹40 -> [Outcome.potentialNonCompliance] (R8).
/// 2. Glossy bottle with unreadable `mfg_date` -> [Outcome.evidenceNeeded].
class FakeInspectionRepository implements InspectionRepository {
  FakeInspectionRepository({
    this.uploadDelay = const Duration(seconds: 1),
    this.finalizeDelay = const Duration(seconds: 4),
    this.evaluateDelay = const Duration(seconds: 1),
    this.fetchDelay = Duration.zero,
    this.liveEventInterval = const Duration(seconds: 20),
    DateTime? baseTime,
  }) : _baseTime = baseTime ?? DateTime.utc(2026, 12, 19, 10, 0) {
    _feedController = StreamController<InspectionEvent>.broadcast(
      onListen: _startLiveTimer,
      onCancel: _stopLiveTimer,
    );
    _seedData();
  }

  final Duration uploadDelay;
  final Duration finalizeDelay;
  final Duration evaluateDelay;
  final Duration fetchDelay;
  final Duration? liveEventInterval;
  final DateTime _baseTime;

  int get _ruleSetVersion => _ruleSets.first.version;

  /// Newest first; the first entry is active.
  late final List<RuleSet> _ruleSets = [
    RuleSet(
      id: 1,
      version: 1,
      title: 'LM (PC) Rules 2011: core declarations',
      active: true,
      publishedBy: 'seed',
      publishedAt: DateTime.utc(2026, 12, 1),
      rules: [
        for (final (i, (code, title, ref, params)) in const [
          (
            'R0',
            'Scope and exemptions',
            'Rules 3, 26(a)',
            '{"exemptAtOrBelow":10,"exemptAbove":25000}',
          ),
          ('R1', 'Manufacturer or packer', 'Rule 6(1)(a)', '{}'),
          ('R2', 'Common name of commodity', 'Rule 6(1)(b)', '{}'),
          ('R3', 'Net quantity declared', 'Rule 6(1)(c)', '{}'),
          ('R4', 'Standard unit of quantity', 'Rule 6(1)(c)', '{}'),
          (
            'R5',
            'No qualifiers on quantity',
            'Rule 9(2)',
            '{"qualifiers":["approx","about","minimum","not less than","when packed","लगभग","न्यूनतम"]}',
          ),
          ('R7', 'Retail sale price (MRP)', 'Rule 6(1)(e)', '{}'),
          ('R8', 'Month and year of manufacture', 'Rule 6(1)(d)', '{}'),
          ('R9', 'Consumer care details', 'Rule 6(1)(f)', '{}'),
          ('R11', 'Unit sale price', 'Rule 6(11)', '{"failOnAbsent":false}'),
          ('R12', 'Single MRP, no sticker over', 'Rule 6(1)(e), 18(3)', '{}'),
          ('R13', 'Declaration legibility', 'Rule 7', '{}'),
        ].indexed)
          RuleDef(
            id: i + 1,
            ruleSetId: 1,
            code: code,
            title: title,
            legalRef: ref,
            paramsJson: params,
            enabled: true,
          ),
      ],
    ),
  ];

  final Officer _officer = Officer(
    id: 1,
    authUserId: 'fake-officer-asha-patil',
    email: 'asha@nirikshak.demo',
    name: 'Asha Patil',
    role: const bool.fromEnvironment('FAKE_SUPERVISOR')
        ? OfficerRole.supervisor
        : OfficerRole.inspector,
    district: 'Pune',
  );

  final List<Store> _stores = [];
  final Map<int, _DraftInspection> _inspections = {};
  final Map<int, InspectionResult> _results = {};
  final List<InspectionEvent> _events = [];
  late final StreamController<InspectionEvent> _feedController;
  Timer? _liveTimer;
  bool _disposed = false;

  int _nextInspectionId = 101;
  int _photoCount = 0;
  int _liveTickCount = 0;

  void _seedData() {
    _stores.addAll([
      Store(
        id: 1,
        name: 'Annapurna Supermart, Baner',
        district: 'Pune',
        address: 'Shop 4, Baner High Street, Baner, Pune 411045',
        lat: 18.5590,
        lng: 73.7868,
        riskScore: 2.1,
        inspectionCount: 12,
        flaggedCount: 1,
        lastInspectedAt: _baseTime.subtract(const Duration(days: 3)),
      ),
      Store(
        id: 2,
        name: 'Deccan Daily Needs, Shivajinagar',
        district: 'Pune',
        address: '118 FC Road, Shivajinagar, Pune 411004',
        lat: 18.5204,
        lng: 73.8415,
        riskScore: 4.5,
        inspectionCount: 8,
        flaggedCount: 2,
        lastInspectedAt: _baseTime.subtract(const Duration(days: 1)),
      ),
      Store(
        id: 3,
        name: 'Ganesh General Store, Aundh',
        district: 'Pune',
        address: 'Plot 22, ITI Road, Aundh, Pune 411007',
        lat: 18.5602,
        lng: 73.8077,
        riskScore: 1.4,
        inspectionCount: 6,
        flaggedCount: 0,
        lastInspectedAt: _baseTime.subtract(const Duration(days: 7)),
      ),
      Store(
        id: 4,
        name: 'Mahalaxmi Provision, Hadapsar',
        district: 'Pune',
        address: 'Near Gadital Chowk, Hadapsar, Pune 411028',
        lat: 18.5089,
        lng: 73.9259,
        riskScore: 6.8,
        inspectionCount: 15,
        flaggedCount: 5,
        lastInspectedAt: _baseTime.subtract(const Duration(hours: 18)),
      ),
      Store(
        id: 5,
        name: 'Sahyadri Mini Mart, Wakad',
        district: 'Pune',
        address: 'Datta Mandir Road, Wakad, Pune 411057',
        lat: 18.5987,
        lng: 73.7610,
        riskScore: 3.2,
        inspectionCount: 5,
        flaggedCount: 1,
        lastInspectedAt: _baseTime.subtract(const Duration(days: 5)),
      ),
      Store(
        id: 6,
        name: 'Sharma Kirana Stores, Kothrud',
        district: 'Pune',
        address: '14 Karve Road, Near Paud Phata, Kothrud, Pune 411038',
        lat: 18.5074,
        lng: 73.8077,
        riskScore: 5.3,
        inspectionCount: 9,
        flaggedCount: 2,
        lastInspectedAt: _baseTime.subtract(const Duration(days: 2)),
      ),
    ]);

    // Seed three historical results for gallery preview.
    for (var scenario = 0; scenario < 3; scenario++) {
      final id = scenario + 1;
      final store = _stores[scenario == 1 ? 5 : scenario];
      final storeId = store.id!; // Seeded stores always have non-null IDs.
      final timestamp = _baseTime.subtract(Duration(hours: (3 - scenario) * 6));
      final built = _buildScenario(
        inspectionId: id,
        storeId: storeId,
        scenarioIndex: scenario,
        createdAt: timestamp,
      );
      final inspection = built.inspection.copyWith(
        status: InspectionStatus.evaluated,
        outcome: built.outcome,
        ruleSetVersion: _ruleSetVersion,
      );
      final result = InspectionResult(
        inspection: inspection,
        store: store.copyWith(),
        findings: built.findings,
      );
      _results[id] = result;
      _events.add(
        InspectionEvent(
          inspectionId: id,
          storeId: storeId,
          storeName: store.name,
          officerName: _officer.name,
          outcome: built.outcome,
          flaggedRuleCodes: built.findings
              .where((f) => f.outcome == Outcome.potentialNonCompliance)
              .map((f) => f.ruleCode)
              .toList(),
          imageUrl: null,
          storeRiskScore: store.riskScore,
          ruleSetVersion: _ruleSetVersion,
          createdAt: timestamp,
        ),
      );
    }
    _events.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Releases the broadcast stream controller and live simulation timer.
  void dispose() {
    _disposed = true;
    _stopLiveTimer();
    unawaited(_feedController.close());
  }

  void _startLiveTimer() {
    final interval = liveEventInterval;
    if (_disposed || interval == null || interval <= Duration.zero) {
      return;
    }
    _liveTimer?.cancel();
    _liveTimer = Timer.periodic(interval, (_) => _emitSyntheticEvent());
  }

  void _stopLiveTimer() {
    _liveTimer?.cancel();
    _liveTimer = null;
  }

  void _emitSyntheticEvent() {
    if (_disposed || _feedController.isClosed || _stores.isEmpty) {
      return;
    }
    final tick = _liveTickCount++;
    final storeIndex = tick % _stores.length;
    final currentStore = _stores[storeIndex];
    final storeId = currentStore.id!; // Seeded stores always have non-null IDs.
    final inspectionId = _nextInspectionId++;
    final scenarioIndex = tick % 3;
    final timestamp = DateTime.now().toUtc();

    final built = _buildScenario(
      inspectionId: inspectionId,
      storeId: storeId,
      scenarioIndex: scenarioIndex,
      createdAt: timestamp,
    );
    final updatedStore = currentStore.copyWith(
      inspectionCount: currentStore.inspectionCount + 1,
      flaggedCount: built.outcome == Outcome.potentialNonCompliance
          ? currentStore.flaggedCount + 1
          : currentStore.flaggedCount,
      riskScore: built.outcome == Outcome.potentialNonCompliance
          ? (currentStore.riskScore + 0.2).clamp(0.0, 10.0)
          : currentStore.riskScore,
      lastInspectedAt: timestamp,
    );
    _stores[storeIndex] = updatedStore;

    final inspection = built.inspection.copyWith(
      status: InspectionStatus.evaluated,
      outcome: built.outcome,
      ruleSetVersion: _ruleSetVersion,
    );
    _results[inspectionId] = InspectionResult(
      inspection: inspection,
      store: updatedStore.copyWith(),
      findings: built.findings,
    );

    final event = InspectionEvent(
      inspectionId: inspectionId,
      storeId: storeId,
      storeName: updatedStore.name,
      officerName: _officer.name,
      outcome: built.outcome,
      flaggedRuleCodes: built.findings
          .where((f) => f.outcome == Outcome.potentialNonCompliance)
          .map((f) => f.ruleCode)
          .toList(),
      imageUrl: null,
      storeRiskScore: updatedStore.riskScore,
      ruleSetVersion: _ruleSetVersion,
      createdAt: timestamp,
    );
    _events.insert(0, event);
    _feedController.add(event);
  }

  @override
  Future<Officer> me() async {
    await _pause(fetchDelay);
    return _officer.copyWith();
  }

  @override
  Future<List<Store>> list() async {
    await _pause(fetchDelay);
    final sorted = _stores.map((s) => s.copyWith()).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
    return sorted;
  }

  @override
  Future<UploadTicket> requestUpload(int storeId) async {
    await _pause(fetchDelay);
    final inspectionId = _nextInspectionId++;
    final path = 'fake/inspections/$inspectionId.jpg';
    _inspections[inspectionId] = _DraftInspection(
      inspectionId: inspectionId,
      storeId: storeId,
      imagePath: path,
    );
    return UploadTicket(
      inspectionId: inspectionId,
      path: path,
      uploadDescription: 'fake://upload/$inspectionId',
    );
  }

  @override
  Future<void> uploadPhoto(UploadTicket ticket, Uint8List bytes) async {
    final draft = _inspections[ticket.inspectionId];
    if (draft == null) {
      throw StateError('Unknown inspection id: ${ticket.inspectionId}');
    }
    await _pause(uploadDelay);
    draft
      ..scenarioIndex = _photoCount % 3
      ..uploaded = true;
    _photoCount++;
  }

  @override
  Future<Inspection> finalizeUpload(int inspectionId) async {
    final draft = _inspections[inspectionId];
    if (draft == null) {
      throw StateError('Unknown inspection id: $inspectionId');
    }
    await _pause(finalizeDelay);
    final createdAt = _baseTime.add(Duration(minutes: inspectionId));
    final scenario = _buildScenario(
      inspectionId: inspectionId,
      storeId: draft.storeId,
      scenarioIndex: draft.scenarioIndex,
      createdAt: createdAt,
    );
    draft.scenario = scenario;
    return scenario.inspection.copyWith();
  }

  @override
  Future<Inspection> extractPhotos(
    int storeId,
    List<Uint8List> images,
    List<PhotoSurface> surfaces,
    List<PhotoKind> kinds, {
    int? inspectionId,
    InspectionContext? context,
  }) async {
    await _pause(finalizeDelay);
    final id = inspectionId ?? _nextInspectionId++;
    final draft = _inspections.putIfAbsent(
      id,
      () => _DraftInspection(
        inspectionId: id,
        storeId: storeId,
        imagePath: 'fake/inspections/$id.jpg',
      ),
    );
    if (inspectionId == null) {
      draft.scenarioIndex = _photoCount % 3;
      _photoCount++;
    }
    draft
      ..uploaded = true
      ..photoCount =
          (inspectionId == null ? 0 : draft.photoCount) + images.length;
    final createdAt = _baseTime.add(Duration(minutes: id));
    final scenario = _buildScenario(
      inspectionId: id,
      storeId: storeId,
      scenarioIndex: draft.scenarioIndex,
      createdAt: createdAt,
      photoCount: draft.photoCount,
      context: context,
    );
    draft.scenario = scenario;
    return scenario.inspection.copyWith();
  }

  @override
  Future<InspectionResult> confirmAndEvaluate(
    int inspectionId,
    List<LabelField> confirmed,
    double? measuredNetQty, {
    InspectionContext? context,
  }) async {
    final draft = _inspections[inspectionId];
    if (draft == null || draft.scenario == null) {
      throw StateError('Inspection $inspectionId has not been finalized.');
    }
    await _pause(evaluateDelay);

    final storeIndex = _stores.indexWhere((s) => s.id == draft.storeId);
    if (storeIndex == -1) {
      throw StateError('Unknown store id: ${draft.storeId}');
    }
    final scenario = draft.scenario!; // Checked non-null above.
    final currentStore = _stores[storeIndex];
    final nextFlagged = scenario.outcome == Outcome.potentialNonCompliance
        ? currentStore.flaggedCount + 1
        : currentStore.flaggedCount;
    final updatedRisk = scenario.outcome == Outcome.potentialNonCompliance
        ? (currentStore.riskScore + 0.5).clamp(0.0, 10.0)
        : currentStore.riskScore;
    final evaluatedAt = _baseTime.add(Duration(minutes: inspectionId + 2));

    final updatedStore = currentStore.copyWith(
      inspectionCount: currentStore.inspectionCount + 1,
      flaggedCount: nextFlagged,
      riskScore: updatedRisk,
      lastInspectedAt: evaluatedAt,
    );
    _stores[storeIndex] = updatedStore;

    final findings = [
      for (final f in scenario.findings)
        f.copyWith(
          coverage:
              f.coverage ??
              switch (f.outcome) {
                Outcome.passed => CoverageStatus.pass,
                Outcome.potentialNonCompliance => CoverageStatus.fail,
                Outcome.evidenceNeeded => CoverageStatus.notYetObserved,
                Outcome.notApplicable => CoverageStatus.pass,
              },
        ),
    ];
    if (context?.importStatus == ImportStatus.unknown) {
      findings.add(
        Finding(
          inspectionId: inspectionId,
          ruleCode: 'R2',
          title: 'Country of origin (imports)',
          legalRef: 'Rule 6(1)(aa)',
          outcome: Outcome.evidenceNeeded,
          message:
              'Import status is unknown — set Domestic or Imported in Context.',
          coverage: CoverageStatus.needsContext,
        ),
      );
    }

    final evaluatedInspection = scenario.inspection.copyWith(
      status: InspectionStatus.evaluated,
      outcome: scenario.outcome,
      ruleSetVersion: _ruleSetVersion,
      labelFields: confirmed.map((f) => f.copyWith()).toList(),
      measuredNetQty: measuredNetQty,
      commodity: context?.commodity ?? scenario.inspection.commodity,
      premises: context?.premises ?? scenario.inspection.premises,
      importStatus: context?.importStatus ?? scenario.inspection.importStatus,
      locationText: context?.locationText ?? scenario.inspection.locationText,
      ordinaryRetailPackage:
          context?.ordinaryRetailPackage ??
          scenario.inspection.ordinaryRetailPackage,
      packedBeforeSale:
          context?.packedBeforeSale ?? scenario.inspection.packedBeforeSale,
      manufacturerPackerSame:
          context?.manufacturerPackerSame ??
          scenario.inspection.manufacturerPackerSame,
      packageShape: context?.packageShape ?? scenario.inspection.packageShape,
    );

    final result = InspectionResult(
      inspection: evaluatedInspection,
      store: updatedStore.copyWith(),
      findings: findings,
    );
    _results[inspectionId] = result;

    final event = InspectionEvent(
      inspectionId: inspectionId,
      storeId: draft.storeId,
      storeName: updatedStore.name,
      officerName: _officer.name,
      outcome: scenario.outcome,
      flaggedRuleCodes: scenario.findings
          .where((f) => f.outcome == Outcome.potentialNonCompliance)
          .map((f) => f.ruleCode)
          .toList(),
      imageUrl: null,
      storeRiskScore: updatedStore.riskScore,
      ruleSetVersion: _ruleSetVersion,
      createdAt: evaluatedAt,
    );
    _events.insert(0, event);
    if (!_feedController.isClosed) {
      _feedController.add(event);
    }

    return result;
  }

  @override
  Future<InspectionResult> get(int inspectionId) async {
    await _pause(fetchDelay);
    final result = _results[inspectionId];
    if (result == null) {
      throw StateError('Inspection $inspectionId not found.');
    }
    return result;
  }

  @override
  Future<List<InspectionEvent>> gallery(
    int? storeId,
    Outcome? outcome,
    int limit,
    int offset,
  ) async {
    await _pause(fetchDelay);
    final filtered = _events.where((event) {
      if (storeId != null && event.storeId != storeId) {
        return false;
      }
      if (outcome != null && event.outcome != outcome) {
        return false;
      }
      return true;
    }).toList();
    if (offset >= filtered.length) {
      return [];
    }
    final end = (offset + limit).clamp(0, filtered.length);
    return filtered.sublist(offset, end);
  }

  @override
  Stream<InspectionEvent> liveFeed() => _feedController.stream;

  @override
  Future<List<Store>> leaderboard(int limit) async {
    await _pause(fetchDelay);
    final sorted = _stores.map((s) => s.copyWith()).toList()
      ..sort((a, b) {
        final c = b.riskScore.compareTo(a.riskScore);
        return c != 0 ? c : a.id!.compareTo(b.id!);
      });
    return sorted.take(limit.clamp(1, 50)).toList();
  }

  @override
  Future<RuleSet> activeRules() async {
    await _pause(fetchDelay);
    return _ruleSets.first.copyWith();
  }

  @override
  Future<List<RuleSet>> ruleHistory() async {
    await _pause(fetchDelay);
    return [for (final s in _ruleSets) s.copyWith(rules: null)];
  }

  @override
  Future<RuleSet> publishRules(
    String title,
    Map<String, String> paramsByCode,
    Map<String, bool> enabledByCode,
  ) async {
    await _pause(evaluateDelay);
    final current = _ruleSets.first;
    final next = RuleSet(
      id: current.id! + 1,
      version: current.version + 1,
      title: title.trim(),
      active: true,
      publishedBy: _officer.name,
      publishedAt: DateTime.now().toUtc(),
      rules: [
        for (final r in current.rules ?? const <RuleDef>[])
          r.copyWith(
            ruleSetId: current.id! + 1,
            paramsJson: paramsByCode[r.code] ?? r.paramsJson,
            enabled: enabledByCode[r.code] ?? r.enabled,
          ),
      ],
    );
    _ruleSets[0] = current.copyWith(active: false);
    _ruleSets.insert(0, next);
    return next.copyWith();
  }

  @override
  Future<List<RepeatOffender>> repeatOffenders() async {
    await _pause(fetchDelay);
    return [
      RepeatOffender(
        gtin: '8909991000025',
        brand: 'ChaiDesh',
        flaggedCount: 3,
        officerCount: 2,
      ),
      RepeatOffender(
        gtin: '8901234567890',
        brand: 'Sahyadri Foods',
        flaggedCount: 2,
        officerCount: 2,
      ),
    ];
  }

  Future<void> _pause(Duration duration) async {
    if (duration > Duration.zero) {
      await Future<void>.delayed(duration);
    }
  }

  _ScenarioData _buildScenario({
    required int inspectionId,
    required int storeId,
    required int scenarioIndex,
    required DateTime createdAt,
    int photoCount = 1,
    InspectionContext? context,
  }) {
    final data = switch (scenarioIndex % 3) {
      0 => _compliantBiscuitScenario(
        inspectionId: inspectionId,
        storeId: storeId,
        createdAt: createdAt,
      ),
      1 => _stickerOverMrpScenario(
        inspectionId: inspectionId,
        storeId: storeId,
        createdAt: createdAt,
      ),
      _ => _unreadableDateScenario(
        inspectionId: inspectionId,
        storeId: storeId,
        createdAt: createdAt,
      ),
    };
    if (photoCount <= 1 && context == null) return data;
    final updatedFields = [
      for (final (i, f)
          in (data.inspection.labelFields ?? const <LabelField>[]).indexed)
        f.copyWith(photoIndex: photoCount > 1 ? (i % photoCount) : 0),
    ];
    return _ScenarioData(
      inspection: data.inspection.copyWith(
        labelFields: updatedFields,
        commodity: context?.commodity,
        premises: context?.premises,
        importStatus: context?.importStatus,
        locationText: context?.locationText,
        ordinaryRetailPackage: context?.ordinaryRetailPackage,
        packedBeforeSale: context?.packedBeforeSale,
        manufacturerPackerSame: context?.manufacturerPackerSame,
        packageShape: context?.packageShape,
      ),
      outcome: data.outcome,
      findings: data.findings,
    );
  }

  _ScenarioData _compliantBiscuitScenario({
    required int inspectionId,
    required int storeId,
    required DateTime createdAt,
  }) {
    final fields = [
      _field('brand', 'Sahyadri Foods', 0.97, 'SAHYADRI FOODS'),
      _field('generic_name', 'Marie Biscuits', 0.95, 'MARIE BISCUITS'),
      _field('net_quantity', '500 g', 0.98, 'Net Wt. 500 g'),
      _field(
        'qty_qualifier',
        'Net Wt.',
        0.92,
        'Net Wt. 500 g',
      ),
      _field('mrp', '₹60.00', 0.97, 'MRP ₹60.00 (incl. of all taxes)'),
      _field('unit_sale_price', '₹0.12 per g', 0.91, 'USP ₹0.12/g'),
      _field('mfg_date', '10/2026', 0.94, 'MFD: 10/2026'),
      _field('best_before', '06/2027', 0.93, 'USE BY: 06/2027'),
      _field(
        'manufacturer_name_address',
        'Sahyadri Foods Pvt Ltd, Chakan MIDC, Pune 410501',
        0.90,
        'Mfd by Sahyadri Foods Pvt Ltd, Chakan MIDC, Pune 410501',
      ),
      _absent('importer_name_address', 0.92),
      _field('country_of_origin', 'India', 0.98, 'Country of Origin: India'),
      _field('consumer_care_phone', '1800-209-4411', 0.93, '1800-209-4411'),
      _field(
        'consumer_care_email',
        'care@sahyadrifoods.in',
        0.91,
        'care@sahyadrifoods.in',
      ),
      _field(
        'consumer_care_address',
        'Consumer Cell, Chakan MIDC, Pune 410501',
        0.88,
        'Consumer Cell, Chakan MIDC, Pune 410501',
      ),
      _field('gtin', '8901234567890', 0.96, '8901234567890'),
    ];

    final inspection = Inspection(
      id: inspectionId,
      officerId: _officer.id!, // Constant non-null officer ID.
      storeId: storeId,
      imagePath: 'fake/inspections/$inspectionId.jpg',
      status: InspectionStatus.extracted,
      labelFields: fields,
      stickers: const [],
      imageUsable: true,
      packFullyVisible: true,
      categoryGuess: 'biscuits',
      gtin: '8901234567890',
      promptVersion: 'fake-v1',
      extractionMs: finalizeDelay.inMilliseconds,
      createdAt: createdAt,
    );

    final findings = [
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R1',
        title: 'Mandatory declarations present',
        legalRef: 'Rule 6(1)',
        outcome: Outcome.passed,
        message: 'All mandatory retail declarations were found clearly.',
        evidenceText: '500 g · MRP ₹60.00 · MFD 10/2026',
      ),
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R5',
        title: 'Unit sale price present',
        legalRef: 'Rule 6(11)',
        outcome: Outcome.passed,
        message: 'Unit sale price declaration matches the net weight.',
        evidenceText: 'USP ₹0.12/g',
      ),
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R8',
        title: 'No price sticker alteration',
        legalRef: 'Rule 6(3)',
        outcome: Outcome.passed,
        message: 'MRP appears directly printed without an overriding sticker.',
      ),
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R10',
        title: 'Importer declaration',
        legalRef: 'Rule 6(1)(a)',
        outcome: Outcome.notApplicable,
        message: 'Domestic product manufactured in India.',
        advisory: true,
      ),
    ];

    return _ScenarioData(
      inspection: inspection,
      outcome: Outcome.passed,
      findings: findings,
    );
  }

  _ScenarioData _stickerOverMrpScenario({
    required int inspectionId,
    required int storeId,
    required DateTime createdAt,
  }) {
    final fields = [
      _field('brand', 'Deccan Spice Co.', 0.94, 'DECCAN SPICE CO.'),
      _field('generic_name', 'Turmeric Powder', 0.93, 'Haldi Powder'),
      _field('net_quantity', '200 g', 0.96, 'Net Wt 200 g'),
      _field('qty_qualifier', 'Net Wt', 0.89, 'Net Wt 200 g'),
      _field(
        'mrp',
        '₹55.00',
        0.91,
        'Sticker ₹55.00 over printed ₹40.00',
        source: 'sticker',
      ),
      _field('unit_sale_price', '₹0.20 per g', 0.78, '₹0.20/g'),
      _field('mfg_date', '09/2026', 0.92, 'MFD 09/2026'),
      _field('best_before', '08/2027', 0.90, 'Best before 12 months'),
      _field(
        'manufacturer_name_address',
        'Deccan Spice Co., Market Yard, Pune 411037',
        0.87,
        'Deccan Spice Co., Market Yard, Pune 411037',
      ),
      _absent('importer_name_address', 0.90),
      _field('country_of_origin', 'India', 0.95, 'Origin: India'),
      _field('consumer_care_phone', '020-24261122', 0.86, '020-24261122'),
      _field(
        'consumer_care_email',
        'help@deccanspice.in',
        0.81,
        'help@deccanspice.in',
      ),
      _field(
        'consumer_care_address',
        'Market Yard, Pune 411037',
        0.82,
        'Market Yard, Pune 411037',
      ),
      _field('gtin', '8904567890123', 0.92, '8904567890123'),
    ];

    final inspection = Inspection(
      id: inspectionId,
      officerId: _officer.id!, // Constant non-null officer ID.
      storeId: storeId,
      imagePath: 'fake/inspections/$inspectionId.jpg',
      status: InspectionStatus.extracted,
      labelFields: fields,
      stickers: [
        StickerObs(
          coversField: 'mrp',
          stickerText: 'MRP ₹55.00',
          stickerMrp: '55.00',
          underlyingMrp: '40.00',
          originalVisible: true,
        ),
      ],
      imageUsable: true,
      packFullyVisible: true,
      categoryGuess: 'spices',
      gtin: '8904567890123',
      promptVersion: 'fake-v1',
      extractionMs: finalizeDelay.inMilliseconds,
      createdAt: createdAt,
    );

    final findings = [
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R8',
        title: 'Price sticker over MRP',
        legalRef: 'Rule 6(3)',
        outcome: Outcome.potentialNonCompliance,
        message: 'Higher-MRP sticker (₹55.00) over the printed ₹40.00',
        evidenceText: 'Sticker: ₹55.00 · Underlying print: ₹40.00',
      ),
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R1',
        title: 'Mandatory declarations present',
        legalRef: 'Rule 6(1)',
        outcome: Outcome.passed,
        message: 'Core declarations are readable on the pack.',
      ),
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R5',
        title: 'Unit sale price check',
        legalRef: 'Rule 6(11)',
        outcome: Outcome.evidenceNeeded,
        message: 'Unit sale price reading is tentative; verify against MRP.',
        evidenceText: '₹0.20/g',
        retakeHint: 'Straight-on close-up of the price panel',
      ),
    ];

    return _ScenarioData(
      inspection: inspection,
      outcome: Outcome.potentialNonCompliance,
      findings: findings,
    );
  }

  _ScenarioData _unreadableDateScenario({
    required int inspectionId,
    required int storeId,
    required DateTime createdAt,
  }) {
    final fields = [
      _field('brand', 'Narmada Naturals', 0.94, 'NARMADA NATURALS'),
      _field(
        'generic_name',
        'Cold-Pressed Groundnut Oil',
        0.91,
        'Groundnut Oil',
      ),
      _field('net_quantity', '1 L', 0.95, 'Net Qty 1 L'),
      _field('qty_qualifier', 'Net Qty', 0.88, 'Net Qty 1 L'),
      _field('mrp', '₹245.00', 0.92, 'MRP ₹245.00'),
      _field('unit_sale_price', '₹0.245 per ml', 0.80, '₹0.245/ml'),
      LabelField(
        key: 'mfg_date',
        status: FieldStatus.unreadable,
        value: '',
        confidence: 0.42,
        evidence: 'Glare across embossed date strip on glossy bottle',
        source: 'stamped',
        officerVerified: false,
      ),
      _field('best_before', '9 months from manufacture', 0.86, '9 months'),
      _field(
        'manufacturer_name_address',
        'Narmada Naturals, Bhosari MIDC, Pune 411026',
        0.89,
        'Bhosari MIDC, Pune 411026',
      ),
      _absent('importer_name_address', 0.91),
      _field('country_of_origin', 'India', 0.96, 'Made in India'),
      _field('consumer_care_phone', '1800-103-7788', 0.88, '1800-103-7788'),
      _field(
        'consumer_care_email',
        'info@narmadanaturals.in',
        0.86,
        'info@narmadanaturals.in',
      ),
      _field(
        'consumer_care_address',
        'Bhosari MIDC, Pune 411026',
        0.84,
        'Bhosari MIDC, Pune 411026',
      ),
      _field('gtin', '8909876543210', 0.90, '8909876543210'),
    ];

    final inspection = Inspection(
      id: inspectionId,
      officerId: _officer.id!, // Constant non-null officer ID.
      storeId: storeId,
      imagePath: 'fake/inspections/$inspectionId.jpg',
      status: InspectionStatus.extracted,
      labelFields: fields,
      stickers: const [],
      imageUsable: true,
      imageIssue: 'Glare on the glossy bottle date strip',
      packFullyVisible: true,
      categoryGuess: 'edible_oil',
      gtin: '8909876543210',
      promptVersion: 'fake-v1',
      extractionMs: finalizeDelay.inMilliseconds,
      createdAt: createdAt,
    );

    final findings = [
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R4',
        title: 'Manufacture date unreadable',
        legalRef: 'Rule 6(1)(d)',
        outcome: Outcome.evidenceNeeded,
        message: 'Glare prevented reading the month/year of manufacture.',
        evidenceText: 'Embossed date strip obscured by reflection',
        retakeHint: 'Close-up of the date strip',
      ),
      Finding(
        inspectionId: inspectionId,
        ruleCode: 'R1',
        title: 'Core declarations readable',
        legalRef: 'Rule 6(1)',
        outcome: Outcome.passed,
        message:
            'Brand, net quantity, MRP, and manufacturer details are clear.',
      ),
    ];

    return _ScenarioData(
      inspection: inspection,
      outcome: Outcome.evidenceNeeded,
      findings: findings,
    );
  }

  LabelField _field(
    String key,
    String value,
    double confidence,
    String evidence, {
    String source = 'printed',
  }) {
    return LabelField(
      key: key,
      status: FieldStatus.found,
      value: value,
      confidence: confidence,
      evidence: evidence,
      source: source,
      officerVerified: false,
    );
  }

  LabelField _absent(String key, double confidence) {
    return LabelField(
      key: key,
      status: FieldStatus.absent,
      value: '',
      confidence: confidence,
      evidence: '',
      source: 'unknown',
      officerVerified: false,
    );
  }
}

class _DraftInspection {
  _DraftInspection({
    required this.inspectionId,
    required this.storeId,
    required this.imagePath,
  });

  final int inspectionId;
  final int storeId;
  final String imagePath;
  int scenarioIndex = 0;
  int photoCount = 0;
  bool uploaded = false;
  _ScenarioData? scenario;
}

class _ScenarioData {
  _ScenarioData({
    required this.inspection,
    required this.outcome,
    required this.findings,
  });

  final Inspection inspection;
  final Outcome outcome;
  final List<Finding> findings;
}
