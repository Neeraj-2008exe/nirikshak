// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Mandatory disclaimer footer shown on every inspection result screen.
class RulesFooter extends StatelessWidget {
  const RulesFooter({super.key, required this.ruleSetVersion});

  final int ruleSetVersion;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        'Flags for officer review. Not legal advice. Rules v$ruleSetVersion.',
        textAlign: TextAlign.center,
        style: textTheme.bodySmall?.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
