import 'dart:convert';
import 'dart:typed_data';

import 'package:nirikshak_server/src/extraction/label_extractor.dart';
import 'package:nirikshak_server/src/generated/protocol.dart';
import 'package:nirikshak_server/src/seed/seed.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Returns canned JSON (the sticker mock) or fails, without calling Claude.
class FakeExtractor implements LabelExtractor {
  bool fail = false;
  int lastImageCount = 0;

  @override
  Future<Extraction> extractMultiple(List<LabelImage> images) async {
    lastImageCount = images.length;
    if (fail) throw ExtractionException('simulated');
    Map<String, Object> f(String k, String v, {int photoIndex = 0}) => {
      'key': k,
      'status': 'found',
      'value': v,
      'confidence': 0.95,
      'evidence': v,
      'source': 'printed',
      'photo_index': photoIndex,
    };
    return Extraction.parse(
      jsonEncode({
        'fields': [
          f('brand', 'ChaiDesh', photoIndex: 0),
          f('generic_name', 'Tea', photoIndex: 0),
          f('net_quantity', '250 g', photoIndex: 0),
          f(
            'mrp',
            '₹40.00 (incl. of all taxes)',
            photoIndex: images.length > 1 ? 1 : 0,
          ),
          f('gtin', '8909991000025', photoIndex: images.length > 1 ? 1 : 0),
        ],
        'stickers': [
          {
            'covers_field': 'mrp',
            'sticker_text': 'MRP ₹55',
            'sticker_mrp': '₹55.00',
            'underlying_mrp': '₹40.00',
            'original_visible': true,
          },
        ],
        'image_quality': {'usable': true, 'issue': 'none'},
        'pack_fully_visible': true,
        'category_guess': 'food',
      }),
      42,
    );
  }

  @override
  Future<Extraction> extract(Uint8List jpeg) =>
      extractMultiple([LabelImage(bytes: jpeg)]);
}

Future<String> createAccount(Session session, String email) async {
  final user = await AuthUser.db.insertRow(session, AuthUser(scopeNames: {}));
  await EmailAccount.db.insertRow(
    session,
    EmailAccount(authUserId: user.id!, email: email, passwordHash: 'x'),
  );
  return user.id!.uuid;
}

void main() {
  final fake = FakeExtractor();
  LabelExtractor.override = fake;

  withServerpod('Given a signed-in inspector', (sessionBuilder, endpoints) {
    late Session session;
    late TestSessionBuilder asha;
    late int storeId;

    setUp(() async {
      fake.fail = false;
      session = sessionBuilder.build();
      await Seed.ifEmpty(session);
      asha = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          await createAccount(session, 'asha@nirikshak.demo'),
          {},
        ),
      );
      storeId = (await Store.db.findFirstRow(session))!.id!;
    });

    Future<int> uploadPhoto() async {
      final t = await endpoints.inspection.requestUpload(asha, storeId);
      await session.storage.storeFile(
        storageId: 'public',
        path: t.path,
        byteData: ByteData.sublistView(Uint8List.fromList([0xFF, 0xD8, 1])),
      );
      return t.inspectionId;
    }

    test('sticker over MRP is flagged and broadcast to the gallery', () async {
      final id = await uploadPhoto();
      final read = await endpoints.inspection.finalizeUpload(asha, id);
      expect(read.status, InspectionStatus.extracted);
      expect(read.labelFields, hasLength(15));
      expect(read.stickers?.single.stickerMrp, '₹55.00');

      final res = await endpoints.inspection.confirmAndEvaluate(
        asha,
        id,
        read.labelFields!,
        null,
      );
      expect(res.inspection.outcome, Outcome.potentialNonCompliance);
      expect(res.inspection.ruleSetVersion, 1);
      expect(
        res.findings.where((f) => f.ruleCode == 'R8').single.outcome,
        Outcome.potentialNonCompliance,
      );
      expect(res.store.inspectionCount, 1);
      // One fresh flagged inspection: raw 1.0 → 1.0 / 1.2 × 10 ≈ 8.33 (red).
      expect(res.store.riskScore, closeTo(8.33, 0.01));

      final gallery = await endpoints.inspection.gallery(
        asha,
        null,
        null,
        20,
        0,
      );
      expect(gallery.single.inspectionId, id);
      expect(gallery.single.flaggedRuleCodes, contains('R8'));
      expect(
        await endpoints.inspection.gallery(asha, null, Outcome.passed, 20, 0),
        isEmpty,
      );
    });

    test('a failed read still lets the officer enter fields by hand', () async {
      fake.fail = true;
      final id = await uploadPhoto();
      final read = await endpoints.inspection.finalizeUpload(asha, id);
      expect(read.status, InspectionStatus.extractionFailed);

      final res = await endpoints.inspection.confirmAndEvaluate(
        asha,
        id,
        const [],
        null,
      );
      expect(res.inspection.status, InspectionStatus.evaluated);
      expect(res.inspection.labelFields, hasLength(15));
      expect(res.inspection.outcome, isNot(Outcome.passed));
    });

    test('evaluating twice is refused', () async {
      final id = await uploadPhoto();
      final read = await endpoints.inspection.finalizeUpload(asha, id);
      await endpoints.inspection.confirmAndEvaluate(
        asha,
        id,
        read.labelFields!,
        null,
      );
      expect(
        () => endpoints.inspection.confirmAndEvaluate(
          asha,
          id,
          read.labelFields!,
          null,
        ),
        throwsA(anything),
      );
    });

    test('another officer cannot finalize my inspection', () async {
      final id = await uploadPhoto();
      final ravi = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          await createAccount(session, 'ravi@nirikshak.demo'),
          {},
        ),
      );
      expect(
        () => endpoints.inspection.finalizeUpload(ravi, id),
        throwsA(anything),
      );
    });

    test('finalize without an uploaded photo is refused', () async {
      final t = await endpoints.inspection.requestUpload(asha, storeId);
      expect(
        () => endpoints.inspection.finalizeUpload(asha, t.inspectionId),
        throwsA(anything),
      );
    });

    test(
      'multi-photo extract stores photos, photoIndex, and context coverage',
      () async {
        final ctx = InspectionContext(
          commodity: CommodityType.foodAndBeverages,
          premises: PremisesType.retailStore,
          importStatus: ImportStatus.unknown,
          locationText: 'Kothrud shelf 2',
          ordinaryRetailPackage: true,
          packedBeforeSale: TriState.yes,
          manufacturerPackerSame: TriState.unknown,
          packageShape: 'Pouch',
        );
        final fakeBytes = ByteData.sublistView(
          Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 1, 2, 3]),
        );
        final extracted = await endpoints.inspection.extractPhotos(
          asha,
          storeId,
          [fakeBytes, fakeBytes],
          [PhotoSurface.front, PhotoSurface.back],
          [PhotoKind.wholePanel, PhotoKind.closeUp],
          context: ctx,
        );
        expect(fake.lastImageCount, 2);
        expect(extracted.status, InspectionStatus.extracted);
        expect(extracted.importStatus, ImportStatus.unknown);
        expect(
          extracted.labelFields?.firstWhere((f) => f.key == 'mrp').photoIndex,
          1,
        );

        final savedPhotos = await endpoints.inspection.photos(
          asha,
          extracted.id!,
        );
        expect(savedPhotos, hasLength(2));
        expect(savedPhotos[0].surface, PhotoSurface.front);
        expect(savedPhotos[1].surface, PhotoSurface.back);
        expect(savedPhotos[1].kind, PhotoKind.closeUp);

        final res = await endpoints.inspection.confirmAndEvaluate(
          asha,
          extracted.id!,
          extracted.labelFields!,
          null,
          context: ctx,
        );
        expect(res.photos, hasLength(2));
        final r2 = res.findings.firstWhere((f) => f.ruleCode == 'R2');
        expect(r2.coverage, CoverageStatus.needsContext);
      },
    );
  });
}
