// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../data/inspection_flow_notifier.dart';
import '../data/inspection_flow_state.dart';
import '../widgets/error_state_view.dart';
import '../widgets/reading_progress_view.dart';
import 'capture_screen.dart';
import 'confirm_screen.dart';
import 'context_screen.dart';
import 'report_screen.dart';
import 'result_screen.dart';

/// Orchestrates the 5-step workflow for a single selected [store]:
/// Context -> Capture -> Confirm -> Result -> Report.
class InspectionFlowScreen extends ConsumerStatefulWidget {
  const InspectionFlowScreen({super.key, required this.store});

  final Store store;

  @override
  ConsumerState<InspectionFlowScreen> createState() =>
      _InspectionFlowScreenState();
}

class _InspectionFlowScreenState extends ConsumerState<InspectionFlowScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(inspectionFlowProvider.notifier).startForStore(widget.store);
      }
    });
  }

  String _titleFor(InspectionFlowState state) {
    return switch (state) {
      InspectionContextStep() => 'Inspection context',
      InspectionIdle() => 'Capture label',
      InspectionUploading() => 'Uploading photos',
      InspectionReading() => 'Reading label',
      InspectionReadyToConfirm() => 'Confirm details',
      InspectionEvaluating() => 'Checking rules',
      InspectionDone() => 'Inspection result',
      InspectionReport() => 'Inspection report',
      InspectionFailed() => 'Needs attention',
    };
  }

  bool _hasInProgressInspection(InspectionFlowState state) {
    return switch (state) {
      InspectionContextStep() => false,
      InspectionIdle(:final photos) => photos.isNotEmpty,
      InspectionUploading() => true,
      InspectionReading() => true,
      InspectionReadyToConfirm() => true,
      InspectionEvaluating() => true,
      InspectionDone() => false,
      InspectionReport() => false,
      InspectionFailed(:final photos) => photos.isNotEmpty,
    };
  }

  Future<bool> _confirmDiscard() async {
    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Leave inspection?'),
          content: const Text(
            'Your captured photos and edits will be lost if you go back.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Stay'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Discard'),
            ),
          ],
        );
      },
    );
    return shouldLeave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(inspectionFlowProvider);
    final notifier = ref.read(inspectionFlowProvider.notifier);
    final hasInProgress = _hasInProgressInspection(state);

    return PopScope(
      canPop: !hasInProgress,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final discard = await _confirmDiscard();
        if (discard && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(_titleFor(state))),
        body: switch (state) {
          InspectionContextStep(context: final inspContext) => ContextScreen(
            store: widget.store,
            initialContext: inspContext,
            onChanged: notifier.updateContext,
            onContinue: notifier.proceedToCapture,
          ),
          InspectionIdle(
            :final photos,
            :final measuredNetQty,
            :final store,
            :final isCaptureMore,
          ) =>
            CaptureScreen(
              store: widget.store,
              photos: store?.id == widget.store.id ? photos : const [],
              measuredNetQty: store?.id == widget.store.id
                  ? measuredNetQty
                  : null,
              isCaptureMore: isCaptureMore,
              onPhotoAdded: (bytes, surface, kind) =>
                  notifier.addPhoto(bytes, surface: surface, kind: kind),
              onPhotoRemoved: notifier.removePhotoAt,
              onMeasuredQtyChanged: notifier.setMeasuredNetQty,
              onAnalyze: notifier.submitPhoto,
              onBackToContext: notifier.backToContext,
            ),
          InspectionUploading() => const ReadingProgressView(
            title: 'Uploading photos…',
            subtitle: 'Sending compressed images securely for label reading.',
          ),
          InspectionReading(
            :final currentPhotoIndex,
            :final totalPhotos,
          ) =>
            ReadingProgressView(
              title: totalPhotos > 1
                  ? 'Reading photo $currentPhotoIndex of $totalPhotos'
                  : 'Reading label…',
              subtitle: 'The AI only reads. You confirm. The rules decide.',
              progress: totalPhotos > 0
                  ? currentPhotoIndex / totalPhotos
                  : null,
            ),
          InspectionReadyToConfirm(
            :final inspection,
            :final fields,
            :final stickers,
            :final photos,
            :final extractionFailed,
            :final measuredNetQty,
          ) =>
            ConfirmScreen(
              inspection: inspection,
              fields: fields,
              stickers: stickers,
              photoBytes: photos.first.bytes,
              photos: photos,
              extractionFailed: extractionFailed,
              measuredNetQty: measuredNetQty,
              onFieldUpdated: notifier.updateField,
              onMeasuredQtyChanged: notifier.setMeasuredNetQty,
              onConfirmAndCheck: notifier.confirmAndEvaluate,
            ),
          InspectionEvaluating() => const ReadingProgressView(
            title: 'Checking rules…',
            subtitle: 'Applying Legal Metrology (Packaged Commodities) Rules.',
          ),
          InspectionDone(:final result, :final photos) => ResultScreen(
            result: result,
            photoBytes: photos.isEmpty ? null : photos.first.bytes,
            onCaptureMore: notifier.captureMore,
            onViewReport: notifier.openReport,
            onInspectAnother: notifier.inspectAnotherPack,
            onDone: () => Navigator.of(context).pop(),
          ),
          InspectionReport(
            :final result,
            :final photos,
            context: final inspContext,
          ) =>
            ReportScreen(
              result: result,
              photos: photos,
              contextInfo: inspContext,
              onBackToResult: notifier.backToResult,
              onInspectAnother: notifier.inspectAnotherPack,
              onDone: () => Navigator.of(context).pop(),
            ),
          InspectionFailed(:final message, :final canRetry) => ErrorStateView(
            title: 'Could not complete step',
            message: message,
            onRetry: canRetry ? notifier.retry : null,
            onSecondaryAction: notifier.returnToEditableScreen,
            secondaryLabel: 'Back',
          ),
        },
      ),
    );
  }
}
