import 'dart:typed_data';

import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/label_fields.dart';

/// Maximum photos allowed for a single inspection.
const int kMaxPhotosPerInspection = 6;

/// One photo captured in the Surface Checklist before/after extraction.
final class CapturedPhoto {
  const CapturedPhoto({
    required this.bytes,
    required this.surface,
    required this.kind,
    this.uploaded = false,
  });

  final Uint8List bytes;
  final PhotoSurface surface;
  final PhotoKind kind;
  final bool uploaded;

  CapturedPhoto copyWith({
    Uint8List? bytes,
    PhotoSurface? surface,
    PhotoKind? kind,
    bool? uploaded,
  }) {
    return CapturedPhoto(
      bytes: bytes ?? this.bytes,
      surface: surface ?? this.surface,
      kind: kind ?? this.kind,
      uploaded: uploaded ?? this.uploaded,
    );
  }
}

/// Which network/processing step failed, used to resume cleanly on retry.
enum InspectionFailedStep {
  requestUpload,
  uploadPhoto,
  finalizeUpload,
  confirmAndEvaluate,
}

/// Explicit state machine for the 5-step flow:
/// Context -> Capture -> Confirm -> Result -> Report.
sealed class InspectionFlowState {
  const InspectionFlowState();
}

/// Step 1: Officer fills in inspection context before capturing photos.
final class InspectionContextStep extends InspectionFlowState {
  const InspectionContextStep({
    required this.store,
    required this.context,
  });

  final Store store;
  final InspectionContext context;
}

/// Step 2: Capture photos onto the surface checklist (1..6 photos).
final class InspectionIdle extends InspectionFlowState {
  const InspectionIdle({
    this.store,
    this.context,
    this.photos = const [],
    this.measuredNetQty,
    this.isCaptureMore = false,
  });

  final Store? store;
  final InspectionContext? context;
  final List<CapturedPhoto> photos;
  final double? measuredNetQty;
  final bool isCaptureMore;

  /// First photo bytes (backward-compat convenience).
  Uint8List? get photoBytes => photos.isEmpty ? null : photos.first.bytes;
}

/// Requesting an upload ticket / preparing photos.
final class InspectionUploading extends InspectionFlowState {
  const InspectionUploading({
    required this.store,
    required this.photos,
  });

  final Store store;
  final List<CapturedPhoto> photos;

  Uint8List get photoBytes => photos.first.bytes;
}

/// Waiting for the server to finish reading the photos with the vision model.
final class InspectionReading extends InspectionFlowState {
  const InspectionReading({
    required this.store,
    required this.photos,
    required this.currentPhotoIndex,
    required this.totalPhotos,
    this.inspectionId,
  });

  final Store store;
  final List<CapturedPhoto> photos;
  final int currentPhotoIndex; // 1-based for display ("Reading photo k of N")
  final int totalPhotos;
  final int? inspectionId;

  Uint8List get photoBytes => photos.first.bytes;
}

/// Step 3: Label extraction completed (or failed gracefully); officer verifies fields.
final class InspectionReadyToConfirm extends InspectionFlowState {
  const InspectionReadyToConfirm({
    required this.store,
    required this.inspection,
    required this.fields,
    required this.stickers,
    required this.photos,
    required this.extractionFailed,
    this.context,
    this.measuredNetQty,
  });

  final Store store;
  final Inspection inspection;
  final List<LabelField> fields;
  final List<StickerObs> stickers;
  final List<CapturedPhoto> photos;
  final bool extractionFailed;
  final InspectionContext? context;
  final double? measuredNetQty;

  Uint8List get photoBytes => photos.first.bytes;

  InspectionReadyToConfirm copyWith({
    List<LabelField>? fields,
    double? measuredNetQty,
    bool clearMeasuredNetQty = false,
  }) {
    return InspectionReadyToConfirm(
      store: store,
      inspection: inspection,
      fields: fields ?? this.fields,
      stickers: stickers,
      photos: photos,
      extractionFailed: extractionFailed,
      context: context,
      measuredNetQty: clearMeasuredNetQty
          ? null
          : (measuredNetQty ?? this.measuredNetQty),
    );
  }
}

/// Sending officer-confirmed fields to the server rules engine.
final class InspectionEvaluating extends InspectionFlowState {
  const InspectionEvaluating({
    required this.store,
    required this.inspection,
    required this.fields,
    required this.stickers,
    required this.photos,
    required this.extractionFailed,
    this.measuredNetQty,
  });

  final Store store;
  final Inspection inspection;
  final List<LabelField> fields;
  final List<StickerObs> stickers;
  final List<CapturedPhoto> photos;
  final bool extractionFailed;
  final double? measuredNetQty;
}

/// Step 4: Evaluation finished and the server returned an [InspectionResult].
final class InspectionDone extends InspectionFlowState {
  const InspectionDone({
    required this.store,
    required this.result,
    required this.photos,
    this.context,
  });

  final Store store;
  final InspectionResult result;
  final List<CapturedPhoto> photos;
  final InspectionContext? context;

  Uint8List? get photoBytes => photos.isEmpty ? null : photos.first.bytes;
}

/// Step 5: Full inspection summary report ready for review.
final class InspectionReport extends InspectionFlowState {
  const InspectionReport({
    required this.store,
    required this.result,
    required this.photos,
    this.context,
  });

  final Store store;
  final InspectionResult result;
  final List<CapturedPhoto> photos;
  final InspectionContext? context;
}

/// A step failed; [canRetry] resumes from [failedStep] without losing data.
final class InspectionFailed extends InspectionFlowState {
  const InspectionFailed({
    required this.message,
    required this.canRetry,
    required this.failedStep,
    this.store,
    this.photos = const [],
    this.measuredNetQty,
  });

  final String message;
  final bool canRetry;
  final InspectionFailedStep failedStep;
  final Store? store;
  final List<CapturedPhoto> photos;
  final double? measuredNetQty;

  Uint8List? get photoBytes => photos.isEmpty ? null : photos.first.bytes;
}

/// Builds 15 empty editable label fields in the required display order.
List<LabelField> emptyLabelFields({
  FieldStatus defaultStatus = FieldStatus.unreadable,
}) {
  return [
    for (final meta in kLabelFields)
      LabelField(
        key: meta.key,
        status: defaultStatus,
        value: '',
        confidence: 0.0,
        evidence: '',
        source: 'unknown',
        officerVerified: false,
      ),
  ];
}

/// Normalizes [extracted] into the exact 15 ordered fields, inserting empty
/// entries for any missing keys.
List<LabelField> normalizeLabelFields(List<LabelField>? extracted) {
  final byKey = <String, LabelField>{
    if (extracted != null)
      for (final field in extracted) field.key: field.copyWith(),
  };

  return [
    for (final meta in kLabelFields)
      byKey[meta.key] ??
          LabelField(
            key: meta.key,
            status: FieldStatus.absent,
            value: '',
            confidence: 0.0,
            evidence: '',
            source: 'unknown',
            officerVerified: false,
          ),
  ];
}

/// Default context starting point for Step 1.
InspectionContext defaultInspectionContext(Store store) {
  return InspectionContext(
    commodity: CommodityType.foodAndBeverages,
    premises: PremisesType.retailStore,
    importStatus: ImportStatus.unknown,
    locationText: store.address,
    ordinaryRetailPackage: true,
    packedBeforeSale: TriState.yes,
    manufacturerPackerSame: TriState.unknown,
    packageShape: 'Pouch',
  );
}
