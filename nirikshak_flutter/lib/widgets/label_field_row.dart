// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/confidence_band.dart';
import '../app/label_fields.dart';
import '../app/motion.dart';
import '../app/theme.dart';

/// Displays one of the 15 extracted label fields with confidence band & quote.
class LabelFieldRow extends StatelessWidget {
  const LabelFieldRow({
    super.key,
    required this.field,
    required this.imageUsable,
    required this.onTap,
  });

  final LabelField field;
  final bool imageUsable;
  final VoidCallback onTap;

  String? get _statusNote {
    switch (field.status) {
      case FieldStatus.absent:
        return 'Not on pack';
      case FieldStatus.unreadable:
        return "Can't read";
      case FieldStatus.found:
        return null;
    }
  }

  static IconData _bandIcon(ConfidenceBand band) => switch (band) {
    ConfidenceBand.reliable => Icons.check_rounded,
    ConfidenceBand.tentative => Icons.priority_high_rounded,
    ConfidenceBand.unreadable => Icons.visibility_off_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final band = confidenceBandFor(field, imageUsable: imageUsable);
    final bandStyle = BandStyle.of(band);
    final textTheme = Theme.of(context).textTheme;
    final statusNote = _statusNote;
    final evidence = field.evidence.trim();
    final displayValue = field.value.trim().isEmpty ? '—' : field.value.trim();

    return AnimatedContainer(
      duration: AppMotion.sheet,
      curve: AppMotion.ease,
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: field.officerVerified
              ? AppColors.verifiedFg.withValues(alpha: 0.45)
              : AppColors.border,
        ),
        boxShadow: AppShadows.card,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: bandStyle.backgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _bandIcon(band),
                      size: 18,
                      color: bandStyle.color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                labelForFieldKey(field.key),
                                style: textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                            if (field.photoIndex != null) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceMuted,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  'Photo ${field.photoIndex! + 1}',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: AppColors.textSecondary,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                            ],
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: bandStyle.backgroundColor,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                bandStyle.label,
                                style: textTheme.labelSmall?.copyWith(
                                  color: bandStyle.color,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          displayValue,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                        if (statusNote != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            statusNote,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                        if (evidence.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceMuted,
                              borderRadius: BorderRadius.circular(
                                AppRadius.input,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.format_quote_rounded,
                                  size: 14,
                                  color: AppColors.n500,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    '"$evidence"',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: AppColors.n700,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        AnimatedSize(
                          duration: AppMotion.sheet,
                          curve: AppMotion.ease,
                          alignment: Alignment.topLeft,
                          child: field.officerVerified
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: PopIn(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.verifiedBg,
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.verified_outlined,
                                            size: 14,
                                            color: AppColors.verifiedFg,
                                          ),
                                          const SizedBox(width: 4),
                                          Flexible(
                                            child: Text(
                                              'Verified by you',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                    color: AppColors.verifiedFg,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox(width: double.infinity),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      size: 22,
                      color: AppColors.n500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
