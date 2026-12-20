// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Optional decimal input for measured net quantity (g or ml, tare removed).
class MeasuredQtyField extends StatelessWidget {
  const MeasuredQtyField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.errorText,
    this.enabled = true,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final bool enabled;

  /// Parses [raw] into a positive number, returning `(value, errorMessage)`.
  static (double?, String?) parseAndValidate(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return (null, null);
    }
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed <= 0) {
      return (null, 'Enter a positive number greater than 0.');
    }
    return (parsed, null);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.done,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Measured net quantity (g or ml, tare removed)',
        hintText: 'Optional, e.g. 500 or 492.5',
        errorText: errorText,
        helperText: 'Optional. Used to check net quantity tolerance.',
        helperMaxLines: 2,
      ),
    );
  }
}
