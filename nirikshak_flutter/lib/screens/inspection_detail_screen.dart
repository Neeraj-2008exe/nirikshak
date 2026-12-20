// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/gallery_notifier.dart';
import '../widgets/error_state_view.dart';
import '../widgets/loading_state_view.dart';
import 'result_screen.dart';

/// Read-only inspection detail screen opened from the Gallery tab.
class InspectionDetailScreen extends ConsumerWidget {
  const InspectionDetailScreen({super.key, required this.inspectionId});

  final int inspectionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(inspectionDetailProvider(inspectionId));

    return Scaffold(
      appBar: AppBar(title: const Text('Inspection result')),
      body: detailAsync.when(
        loading: () => const LoadingStateView(
          message: 'Loading inspection...',
        ),
        error: (error, _) => ErrorStateView(
          title: 'Could not load inspection',
          message: '$error',
          onRetry: () => ref.invalidate(inspectionDetailProvider(inspectionId)),
        ),
        data: (result) => ResultScreen(
          result: result,
          imageUrl: result.inspection.imageUrl,
          readOnly: true,
          onDone: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}
