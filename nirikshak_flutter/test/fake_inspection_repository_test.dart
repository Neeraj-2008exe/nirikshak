import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/label_fields.dart';
import 'package:nirikshak/data/fake_inspection_repository.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

void main() {
  late FakeInspectionRepository repo;

  setUp(() {
    repo = FakeInspectionRepository(
      uploadDelay: Duration.zero,
      finalizeDelay: Duration.zero,
      evaluateDelay: Duration.zero,
      fetchDelay: Duration.zero,
    );
  });

  tearDown(() {
    repo.dispose();
  });

  test('returns Asha Patil and 6 sorted Pune stores', () async {
    final officer = await repo.me();
    expect(officer.name, 'Asha Patil');
    expect(officer.role, OfficerRole.inspector);
    expect(officer.district, 'Pune');

    final stores = await repo.list();
    expect(stores, hasLength(6));
    expect(stores.any((s) => s.name.contains('Sharma Kirana Stores')), isTrue);
    expect(stores.every((s) => s.district == 'Pune'), isTrue);
  });

  test('cycles through the three deterministic scenarios', () async {
    final stores = await repo.list();
    final storeId = stores.first.id!;
    final bytes = Uint8List.fromList([1, 2, 3]);

    // Scenario 0: compliant biscuit pack -> passed.
    final t0 = await repo.requestUpload(storeId);
    await repo.uploadPhoto(t0, bytes);
    final i0 = await repo.finalizeUpload(t0.inspectionId);
    expect(i0.labelFields, hasLength(kLabelFields.length));
    final r0 = await repo.confirmAndEvaluate(
      t0.inspectionId,
      i0.labelFields ?? const [],
      500,
    );
    expect(r0.inspection.outcome, Outcome.passed);

    // Scenario 1: ₹55 sticker over ₹40 -> potentialNonCompliance with R8.
    final t1 = await repo.requestUpload(storeId);
    await repo.uploadPhoto(t1, bytes);
    final i1 = await repo.finalizeUpload(t1.inspectionId);
    final r1 = await repo.confirmAndEvaluate(
      t1.inspectionId,
      i1.labelFields ?? const [],
      null,
    );
    expect(r1.inspection.outcome, Outcome.potentialNonCompliance);
    final r8 = r1.findings.firstWhere((f) => f.ruleCode == 'R8');
    expect(r8.title, 'Price sticker over MRP');
    expect(r8.legalRef, 'Rule 6(3)');
    expect(
      r8.message,
      'Higher-MRP sticker (₹55.00) over the printed ₹40.00',
    );

    // Scenario 2: glossy bottle with unreadable mfg_date -> evidenceNeeded.
    final t2 = await repo.requestUpload(storeId);
    await repo.uploadPhoto(t2, bytes);
    final i2 = await repo.finalizeUpload(t2.inspectionId);
    final r2 = await repo.confirmAndEvaluate(
      t2.inspectionId,
      i2.labelFields ?? const [],
      null,
    );
    expect(r2.inspection.outcome, Outcome.evidenceNeeded);
    expect(
      r2.findings.any((f) => f.retakeHint == 'Close-up of the date strip'),
      isTrue,
    );
  });
}
