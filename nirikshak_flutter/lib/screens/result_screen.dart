import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/motion.dart';
import '../app/theme.dart';
import '../widgets/finding_card.dart';
import '../widgets/flow_widgets.dart';
import '../widgets/rules_footer.dart';
import 'full_screen_photo_viewer.dart';

/// Displays the deterministic rule evaluation outcome, grouped findings, and
/// mandatory disclaimer footer.
class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.result,
    this.photoBytes,
    this.imageUrl,
    this.readOnly = false,
    this.onInspectAnother,
    this.onCaptureMore,
    this.onViewReport,
    required this.onDone,
  });

  final InspectionResult result;
  final Uint8List? photoBytes;
  final String? imageUrl;
  final bool readOnly;
  final VoidCallback? onInspectAnother;
  final VoidCallback? onCaptureMore;
  final VoidCallback? onViewReport;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final outcome = result.inspection.outcome ?? Outcome.evidenceNeeded;
    final style = OutcomeStyle.of(outcome);
    final ruleSetVersion = result.inspection.ruleSetVersion ?? 1;

    final nonCompliance = <Finding>[];
    final evidenceNeeded = <Finding>[];
    final passed = <Finding>[];
    final other = <Finding>[];

    for (final finding in result.findings) {
      if (finding.advisory || finding.outcome == Outcome.notApplicable) {
        other.add(finding);
      } else {
        switch (finding.outcome) {
          case Outcome.potentialNonCompliance:
            nonCompliance.add(finding);
          case Outcome.evidenceNeeded:
            evidenceNeeded.add(finding);
          case Outcome.passed:
            passed.add(finding);
          case Outcome.notApplicable:
            other.add(finding);
        }
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!readOnly) ...[
            const StepProgress(current: 3),
            const SizedBox(height: 16),
          ],
          _OutcomeBanner(
            style: style,
            storeName: result.store.name,
            flagged: nonCompliance.length,
            evidence: evidenceNeeded.length,
            passed: passed.length,
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 600;
              final beforePane = _BeforePhotoPane(
                photoBytes: photoBytes,
                imageUrl: imageUrl ?? result.inspection.imageUrl,
              );
              final afterPane = _AfterFindingsPane(
                nonCompliance: nonCompliance,
                evidenceNeeded: evidenceNeeded,
                passed: passed,
                other: other,
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: beforePane),
                    const SizedBox(width: 16),
                    Expanded(flex: 3, child: afterPane),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  beforePane,
                  const SizedBox(height: 16),
                  afterPane,
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          RulesFooter(ruleSetVersion: ruleSetVersion),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (!readOnly && onViewReport != null)
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onViewReport,
                    icon: const Icon(Icons.description_outlined, size: 18),
                    label: const Text('View report'),
                  ),
                ),
              if (!readOnly && onCaptureMore != null)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onCaptureMore,
                    icon: const Icon(Icons.add_a_photo_outlined, size: 18),
                    label: const Text('Capture more'),
                  ),
                ),
              if (!readOnly && onInspectAnother != null)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onInspectAnother,
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Inspect another pack'),
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: readOnly
                    ? FilledButton(
                        onPressed: onDone,
                        child: const Text('Done'),
                      )
                    : TextButton(
                        onPressed: onDone,
                        child: const Text('Done'),
                      ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _OutcomeBanner extends StatelessWidget {
  const _OutcomeBanner({
    required this.style,
    required this.storeName,
    required this.flagged,
    required this.evidence,
    required this.passed,
  });

  final OutcomeStyle style;
  final String storeName;
  final int flagged;
  final int evidence;
  final int passed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final on = style.onColor;
    final reduced = AppMotion.reduced(context);

    Widget icon = Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: on.withValues(alpha: 0.16),
        shape: BoxShape.circle,
      ),
      child: Icon(style.icon, color: on, size: 28),
    );
    if (!reduced) {
      // One ring ripples out from the icon when the verdict lands.
      icon = Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: on.withValues(alpha: 0.6),
                    width: 2,
                  ),
                ),
              )
              .animate(delay: 350.ms)
              .scaleXY(
                begin: 1,
                end: 2.4,
                duration: 900.ms,
                curve: AppMotion.ease,
              )
              .fadeOut(duration: 900.ms),
          PopIn(delay: 220.ms, child: icon),
        ],
      );
    }

    Widget tally(int n, String label, int index) => Reveal(
      index: index + 3,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: on.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CountUp(
              value: n.toDouble(),
              decimals: 0,
              style: textTheme.labelLarge?.copyWith(
                color: on,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: textTheme.labelMedium?.copyWith(
                color: on.withValues(alpha: 0.9),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );

    return PopIn(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: style.color,
          borderRadius: BorderRadius.circular(AppRadius.panel),
          boxShadow: [
            BoxShadow(
              color: style.color.withValues(alpha: 0.35),
              blurRadius: 30,
              spreadRadius: -6,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                icon,
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        style.labelEn,
                        style: textTheme.headlineSmall?.copyWith(
                          color: on,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        style.labelHi,
                        style: textTheme.titleMedium?.copyWith(
                          color: on.withValues(alpha: 0.92),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(
                  Icons.storefront_outlined,
                  size: 16,
                  color: on.withValues(alpha: 0.85),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    storeName,
                    style: textTheme.bodySmall?.copyWith(
                      color: on.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                tally(flagged, 'flagged', 0),
                tally(evidence, 'need evidence', 1),
                tally(passed, 'passed', 2),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Section heading with an icon badge, e.g. "Before" and "After".
class _PaneHeader extends StatelessWidget {
  const _PaneHeader({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconBadge(icon: icon, size: 30),
        const SizedBox(width: 10),
        Text(
          text,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }
}

/// Collapsible group of findings (passed / not applicable) in a Scalyx card.
class _FindingGroup extends StatelessWidget {
  const _FindingGroup({
    required this.title,
    required this.icon,
    required this.color,
    required this.background,
    required this.findings,
  });

  final String title;
  final IconData icon;
  final Color color;
  final Color background;
  final List<Finding> findings;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: Material(
          type: MaterialType.transparency,
          child: ExpansionTile(
            initiallyExpanded: false,
            leading: IconBadge(
              icon: icon,
              size: 32,
              color: color,
              background: background,
            ),
            title: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
            childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            children: [
              for (final finding in findings) ...[
                FindingCard(finding: finding),
                const SizedBox(height: 8),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BeforePhotoPane extends StatelessWidget {
  const _BeforePhotoPane({
    required this.photoBytes,
    required this.imageUrl,
  });

  final Uint8List? photoBytes;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final bytes = photoBytes;
    final url = imageUrl?.trim();

    Widget imageContent;
    if (bytes != null) {
      imageContent = Semantics(
        button: true,
        label: 'View pack photo full screen',
        child: InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => FullScreenPhotoViewer(photoBytes: bytes),
              ),
            );
          },
          borderRadius: BorderRadius.circular(AppRadius.modal),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.modal),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxHeight: 260),
              color: AppColors.photoBackdrop,
              child: Image.memory(
                bytes,
                fit: BoxFit.contain,
                semanticLabel: 'Captured pack photograph',
              ),
            ),
          ),
        ),
      );
    } else if (url != null && url.isNotEmpty) {
      imageContent = ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.modal),
        child: Container(
          width: double.infinity,
          height: 220,
          color: AppColors.photoBackdrop,
          child: Image.network(
            url,
            fit: BoxFit.contain,
            semanticLabel: 'Saved pack photograph',
            loadingBuilder: (context, child, progress) {
              if (progress == null) {
                return child;
              }
              return const Center(child: CircularProgressIndicator());
            },
            errorBuilder: (context, error, stackTrace) {
              return Center(
                child: Icon(
                  Icons.broken_image_outlined,
                  size: 40,
                  color: colors.onPrimary,
                  semanticLabel: 'Could not load saved photo',
                ),
              );
            },
          ),
        ),
      );
    } else {
      imageContent = Container(
        width: double.infinity,
        height: 160,
        decoration: BoxDecoration(
          color: AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(AppRadius.modal),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 40,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: 8),
            Text(
              'No photo available',
              style: textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PaneHeader(icon: Icons.photo_outlined, text: 'Before'),
        const SizedBox(height: 10),
        imageContent,
      ],
    );
  }
}

class _AfterFindingsPane extends StatelessWidget {
  const _AfterFindingsPane({
    required this.nonCompliance,
    required this.evidenceNeeded,
    required this.passed,
    required this.other,
  });

  final List<Finding> nonCompliance;
  final List<Finding> evidenceNeeded;
  final List<Finding> passed;
  final List<Finding> other;

  String get _passedHeader =>
      passed.length == 1 ? '1 check passed' : '${passed.length} checks passed';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PaneHeader(icon: Icons.rule_rounded, text: 'After'),
        const SizedBox(height: 10),
        for (final (i, finding) in nonCompliance.indexed) ...[
          Reveal(
            index: i + 2,
            child: SizedBox(
              width: double.infinity,
              child: FindingCard(finding: finding),
            ),
          ),
          const SizedBox(height: 8),
        ],
        for (final (i, finding) in evidenceNeeded.indexed) ...[
          Reveal(
            index: nonCompliance.length + i + 2,
            child: SizedBox(
              width: double.infinity,
              child: FindingCard(finding: finding),
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (passed.isNotEmpty) ...[
          Reveal(
            index: nonCompliance.length + evidenceNeeded.length + 2,
            child: _FindingGroup(
              title: _passedHeader,
              icon: Icons.check_rounded,
              color: AppColors.outcomePassed,
              background: AppColors.outcomePassedBg,
              findings: passed,
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (other.isNotEmpty)
          Reveal(
            index: nonCompliance.length + evidenceNeeded.length + 3,
            child: _FindingGroup(
              title: '${other.length} not applicable / advisory',
              icon: Icons.info_outline_rounded,
              color: AppColors.outcomeNotApplicable,
              background: AppColors.outcomeNotApplicableBg,
              findings: other,
            ),
          ),
      ],
    );
  }
}
