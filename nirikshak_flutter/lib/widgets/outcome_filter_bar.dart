// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/theme.dart';

/// Horizontally scrollable outcome filter chips ("All" plus all 4 outcomes).
class OutcomeFilterBar extends StatelessWidget {
  const OutcomeFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final Outcome? selected;
  final ValueChanged<Outcome?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          FilterChip(
            label: const Text('All'),
            selected: selected == null,
            onSelected: (_) => onSelected(null),
          ),
          for (final outcome in Outcome.values) ...[
            const SizedBox(width: 8),
            FilterChip(
              label: Text(OutcomeStyle.of(outcome).labelEn),
              selected: selected == outcome,
              onSelected: (_) => onSelected(outcome),
            ),
          ],
        ],
      ),
    );
  }
}
