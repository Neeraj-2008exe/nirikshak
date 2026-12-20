// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/photo_labels.dart';
import '../app/theme.dart';

/// Displays one deterministic rule [Finding] with legal citation and hints.
class FindingCard extends StatelessWidget {
  const FindingCard({super.key, required this.finding});

  final Finding finding;

  @override
  Widget build(BuildContext context) {
    final style = OutcomeStyle.of(finding.outcome);
    final textTheme = Theme.of(context).textTheme;
    final evidenceText = finding.evidenceText?.trim();
    final retakeHint = finding.retakeHint?.trim();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: style.backgroundColor,
              shape: BoxShape.circle,
            ),
            child: Icon(style.icon, size: 19, color: style.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: style.backgroundColor,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        finding.ruleCode,
                        style: textTheme.labelMedium?.copyWith(
                          color: style.color,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      finding.legalRef,
                      style: textTheme.labelMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (finding.coverage != null)
                      _CoveragePill(coverage: finding.coverage!),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  finding.title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  finding.message,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.n700,
                  ),
                ),
                if (evidenceText != null && evidenceText.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(AppRadius.input),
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
                            evidenceText,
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
                if (retakeHint != null && retakeHint.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.brand50,
                      borderRadius: BorderRadius.circular(AppRadius.input),
                      border: Border.all(color: AppColors.brand100),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.camera_alt_outlined,
                          size: 18,
                          color: AppColors.brand700,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            retakeHint,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.ink,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoveragePill extends StatelessWidget {
  const _CoveragePill({required this.coverage});

  final CoverageStatus coverage;

  @override
  Widget build(BuildContext context) {
    final (fg, bg, icon) = switch (coverage) {
      CoverageStatus.pass => (
        AppColors.outcomePassed,
        AppColors.outcomePassedBg,
        Icons.check_circle_outline,
      ),
      CoverageStatus.fail => (
        AppColors.outcomeNonCompliance,
        AppColors.outcomeNonComplianceBg,
        Icons.cancel_outlined,
      ),
      CoverageStatus.notYetObserved => (
        AppColors.brand700,
        AppColors.brand50,
        Icons.camera_alt_outlined,
      ),
      CoverageStatus.needsContext => (
        AppColors.outcomeEvidenceNeeded,
        AppColors.outcomeEvidenceNeededBg,
        Icons.help_outline_rounded,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            coverageLabel(coverage),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
