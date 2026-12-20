import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import 'inspection_flow_state.dart';
import 'providers.dart';

/// Client-side timeout for upload/read/evaluate calls.
final inspectionFlowTimeoutProvider = Provider<Duration>(
  (ref) => const Duration(seconds: 60),
);

/// Drives the 5-step flow:
/// Context -> Capture (1..6 photos) -> Confirm -> Result -> Report.
///
/// Retains photos, context, inspection ID, and officer edits in memory so
/// failures never lose work and [retry] resumes cleanly. Also supports
/// [captureMore] from the Result screen to add photos onto the same inspection.
class InspectionFlowNotifier extends Notifier<InspectionFlowState> {
  Store? _store;
  InspectionContext? _context;
  List<CapturedPhoto> _photos = [];
  double? _measuredNetQty;
  Inspection? _inspection;
  List<LabelField> _fields = const [];
  List<StickerObs> _stickers = const [];
  bool _extractionFailed = false;
  bool _isRunning = false;
  bool _isCaptureMore = false;
  Timer? _progressTimer;

  @override
  InspectionFlowState build() {
    ref.onDispose(() => _progressTimer?.cancel());
    return const InspectionIdle();
  }

  /// Starts Step 1 (Context) for [store].
  void startForStore(Store store) {
    _clearDraft();
    _store = store;
    final ctx = defaultInspectionContext(store);
    _context = ctx;
    state = InspectionContextStep(store: store, context: ctx);
  }

  /// Updates the draft [InspectionContext] on Step 1.
  void updateContext(InspectionContext context) {
    _context = context;
    final store = _store;
    if (store != null && state is InspectionContextStep) {
      state = InspectionContextStep(store: store, context: context);
    }
  }

  /// Advances from Step 1 (Context) to Step 2 (Capture).
  void proceedToCapture([InspectionContext? context]) {
    if (context != null) _context = context;
    final store = _store;
    if (store == null) return;
    _isCaptureMore = false;
    state = InspectionIdle(
      store: store,
      context: _context,
      photos: List<CapturedPhoto>.unmodifiable(_photos),
      measuredNetQty: _measuredNetQty,
      isCaptureMore: false,
    );
  }

  /// Returns from Step 2 back to Step 1 (Context) without losing photos.
  void backToContext() {
    final store = _store;
    if (store == null) return;
    state = InspectionContextStep(
      store: store,
      context: _context ?? defaultInspectionContext(store),
    );
  }

  /// Resets the flow to inspect another pack at the same store (starts at Step 1).
  void inspectAnotherPack() {
    final store = _store;
    _clearDraft();
    if (store == null) {
      state = const InspectionIdle();
      return;
    }
    _store = store;
    final ctx = defaultInspectionContext(store);
    _context = ctx;
    state = InspectionContextStep(store: store, context: ctx);
  }

  /// Adds a photo to the checklist (max 6). Replaces nothing so multiple
  /// close-ups of the same surface are allowed too.
  void addPhoto(
    Uint8List bytes, {
    required PhotoSurface surface,
    required PhotoKind kind,
  }) {
    if (_photos.length >= kMaxPhotosPerInspection) return;
    _photos = [
      ..._photos,
      CapturedPhoto(bytes: bytes, surface: surface, kind: kind),
    ];
    _emitIdle();
  }

  /// Legacy single-photo helper kept for unit tests and single-shot callers.
  void setPhoto(Uint8List bytes) {
    _photos = [
      CapturedPhoto(
        bytes: bytes,
        surface: PhotoSurface.front,
        kind: PhotoKind.wholePanel,
      ),
    ];
    _inspection = null;
    _fields = const [];
    _stickers = const [];
    _extractionFailed = false;
    _isCaptureMore = false;
    _emitIdle();
  }

  /// Removes the photo at [index] from the checklist (only un-uploaded photos).
  void removePhotoAt(int index) {
    if (index < 0 || index >= _photos.length) return;
    if (_photos[index].uploaded && _isCaptureMore) return;
    _photos = [..._photos]..removeAt(index);
    _emitIdle();
  }

  /// Clears all un-uploaded photos.
  void clearPhoto() {
    _photos = _isCaptureMore
        ? _photos.where((p) => p.uploaded).toList()
        : [];
    if (!_isCaptureMore) {
      _inspection = null;
      _fields = const [];
      _stickers = const [];
      _extractionFailed = false;
    }
    _emitIdle();
  }

  void _emitIdle() {
    state = InspectionIdle(
      store: _store,
      context: _context,
      photos: List<CapturedPhoto>.unmodifiable(_photos),
      measuredNetQty: _measuredNetQty,
      isCaptureMore: _isCaptureMore,
    );
  }

  /// Updates the optional measured net quantity (g or ml, tare removed).
  void setMeasuredNetQty(double? quantity) {
    _measuredNetQty = quantity;
    final current = state;
    if (current is InspectionIdle) {
      state = InspectionIdle(
        store: current.store,
        context: current.context,
        photos: current.photos,
        measuredNetQty: quantity,
        isCaptureMore: current.isCaptureMore,
      );
    } else if (current is InspectionReadyToConfirm) {
      state = current.copyWith(
        measuredNetQty: quantity,
        clearMeasuredNetQty: quantity == null,
      );
    }
  }

  /// Updates a single field after officer verification in the edit sheet.
  void updateField(LabelField updated) {
    final verified = updated.copyWith(
      officerVerified: true,
      confidence: 1.0,
    );
    _fields = [
      for (final field in _fields)
        if (field.key == verified.key) verified else field,
    ];
    final current = state;
    if (current is InspectionReadyToConfirm) {
      state = current.copyWith(fields: List<LabelField>.unmodifiable(_fields));
    }
  }

  /// Sends all new photos to `inspection.extractPhotos` in ONE request and
  /// moves to Step 3 (Confirm). Shows `"Reading photo k of N"` progress while
  /// waiting.
  Future<void> submitPhoto() async {
    if (_isRunning) return;
    final store = _store;
    final storeId = store?.id;
    if (store == null || storeId == null) {
      state = const InspectionFailed(
        message: 'No store selected for this inspection.',
        canRetry: false,
        failedStep: InspectionFailedStep.requestUpload,
      );
      return;
    }
    final pending = _photos.where((p) => !p.uploaded).toList();
    if (pending.isEmpty && _inspection == null) {
      state = InspectionFailed(
        message: 'Please capture at least one photo before analyzing.',
        canRetry: false,
        failedStep: InspectionFailedStep.uploadPhoto,
        store: store,
        photos: _photos,
      );
      return;
    }

    _isRunning = true;
    final repo = ref.read(repositoryProvider);
    final timeout = ref.read(inspectionFlowTimeoutProvider);
    final toSend = pending.isNotEmpty ? pending : _photos;
    final total = toSend.length;
    var shownIndex = 1;

    state = InspectionReading(
      store: store,
      photos: List<CapturedPhoto>.unmodifiable(_photos),
      currentPhotoIndex: shownIndex,
      totalPhotos: total,
      inspectionId: _inspection?.id,
    );

    _progressTimer?.cancel();
    if (total > 1) {
      _progressTimer = Timer.periodic(const Duration(milliseconds: 900), (_) {
        if (shownIndex < total && state is InspectionReading) {
          shownIndex++;
          state = InspectionReading(
            store: store,
            photos: List<CapturedPhoto>.unmodifiable(_photos),
            currentPhotoIndex: shownIndex,
            totalPhotos: total,
            inspectionId: _inspection?.id,
          );
        }
      });
    }

    try {
      final inspection = await repo
          .extractPhotos(
            storeId,
            [for (final p in toSend) p.bytes],
            [for (final p in toSend) p.surface],
            [for (final p in toSend) p.kind],
            inspectionId: _isCaptureMore ? _inspection?.id : null,
            context: _context,
          )
          .timeout(timeout);

      _progressTimer?.cancel();
      _photos = [for (final p in _photos) p.copyWith(uploaded: true)];
      _inspection = inspection;
      final failedExtraction =
          inspection.status == InspectionStatus.extractionFailed;
      _extractionFailed = failedExtraction;

      final prevVerified = {
        for (final f in _fields)
          if (f.officerVerified) f.key: f,
      };
      final normalized = failedExtraction
          ? emptyLabelFields()
          : normalizeLabelFields(inspection.labelFields);
      _fields = [
        for (final f in normalized) prevVerified[f.key] ?? f,
      ];
      _stickers = inspection.stickers ?? const [];
      _isCaptureMore = false;

      state = InspectionReadyToConfirm(
        store: store,
        inspection: inspection,
        fields: List<LabelField>.unmodifiable(_fields),
        stickers: List<StickerObs>.unmodifiable(_stickers),
        photos: List<CapturedPhoto>.unmodifiable(_photos),
        extractionFailed: failedExtraction,
        context: _context,
        measuredNetQty: _measuredNetQty,
      );
    } on TimeoutException {
      _progressTimer?.cancel();
      state = InspectionFailed(
        message:
            'Reading the label took too long. '
            'Your photos are saved—please retry.',
        canRetry: true,
        failedStep: InspectionFailedStep.finalizeUpload,
        store: store,
        photos: _photos,
        measuredNetQty: _measuredNetQty,
      );
    } catch (error) {
      _progressTimer?.cancel();
      state = InspectionFailed(
        message: _friendlyError(error),
        canRetry: true,
        failedStep: InspectionFailedStep.finalizeUpload,
        store: store,
        photos: _photos,
        measuredNetQty: _measuredNetQty,
      );
    } finally {
      _progressTimer?.cancel();
      _isRunning = false;
    }
  }

  /// Sends officer-verified fields + context to the server rules engine.
  Future<void> confirmAndEvaluate() async {
    if (_isRunning) return;
    final store = _store;
    final inspection = _inspection;
    final inspectionId = inspection?.id;

    if (store == null || inspection == null || inspectionId == null) {
      state = InspectionFailed(
        message: 'Inspection data is missing. Please restart.',
        canRetry: false,
        failedStep: InspectionFailedStep.confirmAndEvaluate,
        store: store,
        photos: _photos,
        measuredNetQty: _measuredNetQty,
      );
      return;
    }

    _isRunning = true;
    final repo = ref.read(repositoryProvider);
    final timeout = ref.read(inspectionFlowTimeoutProvider);

    state = InspectionEvaluating(
      store: store,
      inspection: inspection,
      fields: List<LabelField>.unmodifiable(_fields),
      stickers: List<StickerObs>.unmodifiable(_stickers),
      photos: List<CapturedPhoto>.unmodifiable(_photos),
      extractionFailed: _extractionFailed,
      measuredNetQty: _measuredNetQty,
    );

    try {
      final result = await repo
          .confirmAndEvaluate(
            inspectionId,
            List<LabelField>.from(_fields),
            _measuredNetQty,
            context: _context,
          )
          .timeout(timeout);
      ref.invalidate(storesProvider);
      state = InspectionDone(
        store: store,
        result: result,
        photos: List<CapturedPhoto>.unmodifiable(_photos),
        context: _context,
      );
    } on TimeoutException {
      state = InspectionFailed(
        message:
            'Checking the rules timed out. '
            'Your confirmed fields are saved—please retry.',
        canRetry: true,
        failedStep: InspectionFailedStep.confirmAndEvaluate,
        store: store,
        photos: _photos,
        measuredNetQty: _measuredNetQty,
      );
    } catch (error) {
      state = InspectionFailed(
        message: _friendlyError(error),
        canRetry: true,
        failedStep: InspectionFailedStep.confirmAndEvaluate,
        store: store,
        photos: _photos,
        measuredNetQty: _measuredNetQty,
      );
    } finally {
      _isRunning = false;
    }
  }

  /// Task 5: returns to Step 2 (Capture) to append more photos to the SAME
  /// inspection and re-run extraction + rules.
  void captureMore() {
    final store = _store;
    if (store == null || _inspection == null) return;
    _isCaptureMore = true;
    _emitIdle();
  }

  /// Advances from Step 4 (Result) to Step 5 (Report).
  void openReport() {
    final current = state;
    if (current is InspectionDone) {
      state = InspectionReport(
        store: current.store,
        result: current.result,
        photos: current.photos,
        context: current.context,
      );
    }
  }

  /// Returns from Step 5 (Report) back to Step 4 (Result).
  void backToResult() {
    final current = state;
    if (current is InspectionReport) {
      state = InspectionDone(
        store: current.store,
        result: current.result,
        photos: current.photos,
        context: current.context,
      );
    }
  }

  /// Retries whichever step most recently failed, keeping photos & edits.
  Future<void> retry() async {
    final current = state;
    if (current is! InspectionFailed || !current.canRetry) return;
    if (current.failedStep == InspectionFailedStep.confirmAndEvaluate) {
      await confirmAndEvaluate();
      return;
    }
    await submitPhoto();
  }

  /// Returns to the Confirm screen (if extraction already succeeded) or Capture
  /// without discarding the captured photos.
  void returnToEditableScreen() {
    final store = _store;
    final inspection = _inspection;
    if (store != null && inspection != null && _photos.isNotEmpty) {
      state = InspectionReadyToConfirm(
        store: store,
        inspection: inspection,
        fields: List<LabelField>.unmodifiable(_fields),
        stickers: List<StickerObs>.unmodifiable(_stickers),
        photos: List<CapturedPhoto>.unmodifiable(_photos),
        extractionFailed: _extractionFailed,
        context: _context,
        measuredNetQty: _measuredNetQty,
      );
      return;
    }
    _emitIdle();
  }

  void _clearDraft() {
    _progressTimer?.cancel();
    _photos = [];
    _measuredNetQty = null;
    _inspection = null;
    _fields = const [];
    _stickers = const [];
    _extractionFailed = false;
    _isRunning = false;
    _isCaptureMore = false;
    _context = null;
  }

  String _friendlyError(Object error) {
    final raw = error.toString();
    if (raw.startsWith('Exception: ')) {
      return raw.substring('Exception: '.length);
    }
    return raw;
  }
}

/// Global provider for the active inspection flow.
final inspectionFlowProvider =
    NotifierProvider<InspectionFlowNotifier, InspectionFlowState>(
      InspectionFlowNotifier.new,
    );
