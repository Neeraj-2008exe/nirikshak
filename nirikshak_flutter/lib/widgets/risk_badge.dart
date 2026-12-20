// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../app/motion.dart';
import '../app/theme.dart';

/// Compact badge showing a store's risk score and inspection count.
class RiskBadge extends StatelessWidget {
  const RiskBadge({
    super.key,
    required this.riskScore,
    required this.inspectionCount,
  });

  final double riskScore;
  final int inspectionCount;

  String get _countLabel =>
      inspectionCount == 1 ? '1 inspection' : '$inspectionCount inspections';

  @override
  Widget build(BuildContext context) {
    final riskColors = RiskColors.forScore(riskScore);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: 'Risk score ${riskScore.toStringAsFixed(1)}, $_countLabel',
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: riskColors.background,
              borderRadius: BorderRadius.circular(999),
            ),
            child: CountUp(
              value: riskScore,
              prefix: 'Risk ',
              style: textTheme.labelMedium?.copyWith(
                color: riskColors.foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            _countLabel,
            style: textTheme.labelMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
