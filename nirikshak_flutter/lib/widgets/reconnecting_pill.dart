// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../app/theme.dart';

/// Compact status pill shown while the live feed stream is reconnecting.
class ReconnectingPill extends StatelessWidget {
  const ReconnectingPill({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      liveRegion: true,
      label: 'Reconnecting to live inspection updates',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.warningBg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.warningBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.warningFg,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              'Reconnecting…',
              style: textTheme.labelSmall?.copyWith(
                color: AppColors.warningFg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
