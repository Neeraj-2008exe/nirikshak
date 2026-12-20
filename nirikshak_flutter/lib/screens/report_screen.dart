// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/photo_labels.dart';
import '../app/theme.dart';
import '../data/inspection_flow_state.dart';
import '../widgets/flow_widgets.dart';
import '../widgets/rules_footer.dart';

/// Step 5 of 5: Officer inspection summary report with context, photo count,
/// coverage tally, rule set version, and disclaimer footer.
class ReportScreen extends StatelessWidget {
  const ReportScreen({
    super.key,
    required this.result,
    required this.photos,
    this.contextInfo,
    required this.onBackToResult,
    required this.onInspectAnother,
    required this.onDone,
  });

  final InspectionResult result;
  final List<CapturedPhoto> photos;
  final InspectionContext? contextInfo;
  final VoidCallback onBackToResult;
  final VoidCallback onInspectAnother;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final insp = result.inspection;
    final outcome = insp.outcome ?? Outcome.evidenceNeeded;
    final style = OutcomeStyle.of(outcome);
    final ruleSetVersion = insp.ruleSetVersion ?? 1;

    int countCov(CoverageStatus status) =>
        result.findings.where((f) => f.coverage == status).length;

    final passCount = countCov(CoverageStatus.pass);
    final failCount = countCov(CoverageStatus.fail);
    final notObservedCount = countCov(CoverageStatus.notYetObserved);
    final needsContextCount = countCov(CoverageStatus.needsContext);

    final ctx = contextInfo;
    final commodity = ctx?.commodity ?? insp.commodity;
    final premises = ctx?.premises ?? insp.premises;
    final importStatus = ctx?.importStatus ?? insp.importStatus;
    final retail = ctx?.ordinaryRetailPackage ?? insp.ordinaryRetailPackage;
    final packed = ctx?.packedBeforeSale ?? insp.packedBeforeSale;
    final mfgSame = ctx?.manufacturerPackerSame ?? insp.manufacturerPackerSame;
    final shape = ctx?.packageShape ?? insp.packageShape;
    final location = ctx?.locationText ?? insp.locationText;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const StepProgress(current: 4),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: style.color,
              borderRadius: BorderRadius.circular(AppRadius.panel),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Inspection Report #${insp.id ?? '-'}',
                  style: textTheme.labelMedium?.copyWith(
                    color: style.onColor.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  style.labelEn,
                  style: textTheme.headlineSmall?.copyWith(
                    color: style.onColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '${result.store.name} · Rules v$ruleSetVersion',
                  style: textTheme.bodySmall?.copyWith(
                    color: style.onColor.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            icon: Icons.fact_check_outlined,
            title: 'Requirement coverage',
            pill: '${result.findings.length} rules',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                SoftPill(
                  text: 'Pass: $passCount',
                  color: AppColors.outcomePassed,
                  background: AppColors.outcomePassedBg,
                ),
                SoftPill(
                  text: 'Fail: $failCount',
                  color: AppColors.outcomeNonCompliance,
                  background: AppColors.outcomeNonComplianceBg,
                ),
                SoftPill(
                  text: 'Not yet observed: $notObservedCount',
                  color: AppColors.brand700,
                  background: AppColors.brand50,
                ),
                SoftPill(
                  text: 'Needs context: $needsContextCount',
                  color: AppColors.outcomeEvidenceNeeded,
                  background: AppColors.outcomeEvidenceNeededBg,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SectionCard(
            icon: Icons.info_outline_rounded,
            title: 'Inspection context',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (commodity != null)
                  _InfoRow('Commodity', commodityLabel(commodity)),
                if (premises != null)
                  _InfoRow('Premises', premisesLabel(premises)),
                if (importStatus != null)
                  _InfoRow('Import status', importStatusLabel(importStatus)),
                if (retail != null)
                  _InfoRow(
                    'Retail package',
                    retail ? 'Yes' : 'No (non-retail)',
                  ),
                if (packed != null)
                  _InfoRow('Packed before sale', triStateLabel(packed)),
                if (mfgSame != null)
                  _InfoRow('Manufacturer & packer', mfgPackerLabel(mfgSame)),
                if (shape != null && shape.isNotEmpty)
                  _InfoRow('Package shape', shape),
                if (location != null && location.isNotEmpty)
                  _InfoRow('Location', location),
                _InfoRow(
                  'Store risk score',
                  '${result.store.riskScore.toStringAsFixed(1)} / 10',
                ),
              ],
            ),
          ),
          if (photos.isNotEmpty) ...[
            const SizedBox(height: 14),
            SectionCard(
              icon: Icons.photo_library_outlined,
              title: 'Attached evidence photos',
              pill: photos.length == 1 ? '1 photo' : '${photos.length} photos',
              child: SizedBox(
                height: 82,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: photos.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, i) => Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 64,
                          height: 60,
                          child: Image.memory(
                            photos[i].bytes,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        photoSurfaceLabel(photos[i].surface),
                        style: textTheme.labelSmall?.copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          RulesFooter(ruleSetVersion: ruleSetVersion),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: onDone,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Done'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: onInspectAnother,
            icon: const Icon(Icons.add_a_photo_outlined),
            label: const Text('Inspect another pack'),
          ),
          const SizedBox(height: 4),
          TextButton(
            onPressed: onBackToResult,
            child: const Text('Back to result details'),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
