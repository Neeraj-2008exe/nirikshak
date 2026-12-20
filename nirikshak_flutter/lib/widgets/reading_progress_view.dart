// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../app/motion.dart';
import '../app/theme.dart';

/// Progress view shown while uploading a photo, reading a label, or checking rules.
class ReadingProgressView extends StatelessWidget {
  const ReadingProgressView({
    super.key,
    required this.title,
    this.subtitle,
    this.progress,
  });

  final String title;
  final String? subtitle;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final subtitle = this.subtitle;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _ScanningOrb(),
            const SizedBox(height: 24),
            ScanShimmer(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
            if (progress != null) ...[
              const SizedBox(height: 18),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 260),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress!.clamp(0.0, 1.0),
                    minHeight: 6,
                    backgroundColor: AppColors.n200,
                    color: AppColors.brand500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A brand-orange orb with a scanning icon, a pulsing halo and a thin
/// progress ring: the "Claude is reading the label" moment.
class _ScanningOrb extends StatelessWidget {
  const _ScanningOrb();

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 112,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const PulseDot(size: 64, color: AppColors.brand100),
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: AppColors.brand50,
              shape: BoxShape.circle,
              boxShadow: AppShadows.glow,
            ),
            child: const Icon(
              Icons.document_scanner_outlined,
              color: AppColors.brand700,
              size: 32,
            ),
          ),
          const SizedBox.square(
            dimension: 88,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          ),
        ],
      ),
    );
  }
}
