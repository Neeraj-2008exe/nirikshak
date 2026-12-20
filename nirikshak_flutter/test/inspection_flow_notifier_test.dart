import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/label_fields.dart';
import 'package:nirikshak/data/fake_inspection_repository.dart';
import 'package:nirikshak/data/inspection_flow_notifier.dart';
import 'package:nirikshak/data/inspection_flow_state.dart';
import 'package:nirikshak/data/inspection_repository.dart';
import 'package:nirikshak/data/providers.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

class _TestRepoWrapper implements InspectionRepository {
  _TestRepoWrapper(this._inner);

  final FakeInspectionRepository _inner;
  bool failNextExtract = false;
  bool returnExtractionFailed = false;
  Duration? extractExtraDelay;
  int extractCalls = 0;
  int lastPhotoCount = 0;
  int? lastInspectionId;

  @override
  Future<Officer> me() => _inner.me();

  @override
  Future<List<Store>> list() => _inner.list();

  @override
  Future<UploadTicket> requestUpload(int storeId) =>
      _inner.requestUpload(storeId);

  @override
  Future<void> uploadPhoto(UploadTicket ticket, Uint8List bytes) =>
      _inner.uploadPhoto(ticket, bytes);

  @override
  Future<Inspection> finalizeUpload(int inspectionId) =>
      _inner.finalizeUpload(inspectionId);

  @override
  Future<Inspection> extractPhotos(
    int storeId,
    List<Uint8List> images,
    List<PhotoSurface> surfaces,
    List<PhotoKind> kinds, {
    int? inspectionId,
    InspectionContext? context,
  }) async {
    extractCalls++;
    lastPhotoCount = images.length;
    lastInspectionId = inspectionId;
    final extra = extractExtraDelay;
    if (extra != null) {
      await Future<void>.delayed(extra);
    }
    if (failNextExtract) {
      failNextExtract = false;
      throw Exception('Network lost during extraction');
    }
    final inspection = await _inner.extractPhotos(
      storeId,
      images,
      surfaces,
      kinds,
      inspectionId: inspectionId,
      context: context,
    );
    if (returnExtractionFailed) {
      return inspection.copyWith(
        status: InspectionStatus.extractionFailed,
        labelFields: null,
      );
    }
    return inspection;
  }

  @override
  Future<InspectionResult> confirmAndEvaluate(
    int inspectionId,
    List<LabelField> confirmed,
    double? measuredNetQty, {
    InspectionContext? context,
  }) => _inner.confirmAndEvaluate(
    inspectionId,
    confirmed,
    measuredNetQty,
    context: context,
  );

  @override
  Future<InspectionResult> get(int inspectionId) => _inner.get(inspectionId);

  @override
  Future<List<InspectionEvent>> gallery(
    int? storeId,
    Outcome? outcome,
    int limit,
    int offset,
  ) => _inner.gallery(storeId, outcome, limit, offset);

  @override
  Stream<InspectionEvent> liveFeed() => _inner.liveFeed();

  @override
  Future<List<Store>> leaderboard(int limit) => _inner.leaderboard(limit);

  @override
  Future<List<RepeatOffender>> repeatOffenders() => _inner.repeatOffenders();

  @override
  Future<RuleSet> activeRules() => _inner.activeRules();

  @override
  Future<List<RuleSet>> ruleHistory() => _inner.ruleHistory();

  @override
  Future<RuleSet> publishRules(
    String title,
    Map<String, String> paramsByCode,
    Map<String, bool> enabledByCode,
  ) => _inner.publishRules(title, paramsByCode, enabledByCode);
}

void main() {
  late FakeInspectionRepository fakeRepo;
  late _TestRepoWrapper repo;
  late ProviderContainer container;
  late Store store;
  final sampleBytes = Uint8List.fromList([10, 20, 30, 40]);

  setUp(() async {
    fakeRepo = FakeInspectionRepository(
      uploadDelay: Duration.zero,
      finalizeDelay: Duration.zero,
      evaluateDelay: Duration.zero,
      fetchDelay: Duration.zero,
    );
    repo = _TestRepoWrapper(fakeRepo);
    container = ProviderContainer(
      overrides: [
        repositoryProvider.overrideWithValue(repo),
        inspectionFlowTimeoutProvider.overrideWithValue(
          const Duration(milliseconds: 80),
        ),
      ],
    );
    final stores = await fakeRepo.list();
    store = stores.first;
  });

  tearDown(() {
    container.dispose();
    fakeRepo.dispose();
  });

  test('5-step happy path moves Context -> Capture -> Confirm -> Result -> Report', () async {
    final notifier = container.read(inspectionFlowProvider.notifier);
    final seenStates = <Type>[];
    container.listen<InspectionFlowState>(
      inspectionFlowProvider,
      (_, next) => seenStates.add(next.runtimeType),
    );

    notifier.startForStore(store);
    expect(container.read(inspectionFlowProvider), isA<InspectionContextStep>());

    notifier.proceedToCapture(
      defaultInspectionContext(store).copyWith(importStatus: ImportStatus.domestic),
    );
    notifier.addPhoto(
      sampleBytes,
      surface: PhotoSurface.front,
      kind: PhotoKind.wholePanel,
    );
    notifier.addPhoto(
      sampleBytes,
      surface: PhotoSurface.back,
      kind: PhotoKind.closeUp,
    );
    notifier.setMeasuredNetQty(498.5);
    await notifier.submitPhoto();

    expect(repo.lastPhotoCount, 2);
    expect(repo.lastInspectionId, isNull);

    final ready = container.read(inspectionFlowProvider) as InspectionReadyToConfirm;
    expect(ready.fields, hasLength(kLabelFields.length));
    expect(ready.photos, hasLength(2));
    expect(ready.extractionFailed, isFalse);
    expect(ready.measuredNetQty, 498.5);

    await notifier.confirmAndEvaluate();

    final done = container.read(inspectionFlowProvider) as InspectionDone;
    expect(done.result.inspection.outcome, Outcome.passed);
    expect(done.result.inspection.measuredNetQty, 498.5);

    notifier.openReport();
    expect(container.read(inspectionFlowProvider), isA<InspectionReport>());

    expect(
      seenStates,
      containsAllInOrder([
        InspectionContextStep,
        InspectionIdle,
        InspectionReading,
        InspectionReadyToConfirm,
        InspectionEvaluating,
        InspectionDone,
        InspectionReport,
      ]),
    );
  });

  test('captureMore reuses same inspectionId and appends photos', () async {
    final notifier = container.read(inspectionFlowProvider.notifier);
    notifier.startForStore(store);
    notifier.proceedToCapture();
    notifier.addPhoto(
      sampleBytes,
      surface: PhotoSurface.front,
      kind: PhotoKind.wholePanel,
    );
    await notifier.submitPhoto();
    final firstId =
        (container.read(inspectionFlowProvider) as InspectionReadyToConfirm)
            .inspection
            .id!;
    await notifier.confirmAndEvaluate();

    notifier.captureMore();
    final idleMore = container.read(inspectionFlowProvider) as InspectionIdle;
    expect(idleMore.isCaptureMore, isTrue);
    expect(idleMore.photos, hasLength(1));

    notifier.addPhoto(
      sampleBytes,
      surface: PhotoSurface.back,
      kind: PhotoKind.closeUp,
    );
    await notifier.submitPhoto();
    expect(repo.lastInspectionId, firstId);
    expect(repo.lastPhotoCount, 1);
    final updated =
        container.read(inspectionFlowProvider) as InspectionReadyToConfirm;
    expect(updated.photos, hasLength(2));
  });

  test('extractionFailed goes to Confirm with 15 empty editable fields', () async {
    repo.returnExtractionFailed = true;
    final notifier = container.read(inspectionFlowProvider.notifier);
    notifier.startForStore(store);
    notifier.setPhoto(sampleBytes);

    await notifier.submitPhoto();

    final ready = container.read(inspectionFlowProvider) as InspectionReadyToConfirm;
    expect(ready.extractionFailed, isTrue);
    expect(ready.fields, hasLength(kLabelFields.length));
    expect(ready.fields.every((f) => f.value.isEmpty), isTrue);
    expect(ready.fields.every((f) => f.status == FieldStatus.unreadable), isTrue);
    expect(ready.fields.every((f) => !f.officerVerified), isTrue);
  });

  test('network failure keeps photos and retry re-runs extractPhotos', () async {
    repo.failNextExtract = true;
    final notifier = container.read(inspectionFlowProvider.notifier);
    notifier.startForStore(store);
    notifier.setPhoto(sampleBytes);

    await notifier.submitPhoto();

    final failed = container.read(inspectionFlowProvider) as InspectionFailed;
    expect(failed.canRetry, isTrue);
    expect(failed.photos, hasLength(1));
    expect(repo.extractCalls, 1);

    await notifier.retry();

    expect(container.read(inspectionFlowProvider), isA<InspectionReadyToConfirm>());
    expect(repo.extractCalls, 2);
  });

  test('extract timeout produces retryable failure keeping photos', () async {
    repo.extractExtraDelay = const Duration(milliseconds: 250);
    final notifier = container.read(inspectionFlowProvider.notifier);
    notifier.startForStore(store);
    notifier.setPhoto(sampleBytes);

    await notifier.submitPhoto();

    final failed = container.read(inspectionFlowProvider) as InspectionFailed;
    expect(failed.canRetry, isTrue);
    expect(failed.photos, hasLength(1));

    repo.extractExtraDelay = null;
    await notifier.retry();

    expect(container.read(inspectionFlowProvider), isA<InspectionReadyToConfirm>());
    expect(repo.extractCalls, 2);
  });
}
