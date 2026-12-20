// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/label_fields.dart';

/// Modal bottom sheet allowing an officer to edit and verify one [LabelField].
class LabelFieldEditSheet extends StatefulWidget {
  const LabelFieldEditSheet({
    super.key,
    required this.field,
    required this.onSave,
  });

  final LabelField field;
  final ValueChanged<LabelField> onSave;

  @override
  State<LabelFieldEditSheet> createState() => _LabelFieldEditSheetState();
}

class _LabelFieldEditSheetState extends State<LabelFieldEditSheet> {
  late final TextEditingController _valueController;
  late FieldStatus _status;

  @override
  void initState() {
    super.initState();
    _valueController = TextEditingController(text: widget.field.value);
    _status = widget.field.status;
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  void _save() {
    final value = _status == FieldStatus.found
        ? _valueController.text.trim()
        : '';
    final updated = widget.field.copyWith(
      status: _status,
      value: value,
      officerVerified: true,
      confidence: 1.0,
    );
    widget.onSave(updated);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 20 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              labelForFieldKey(widget.field.key),
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            if (widget.field.evidence.trim().isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                'AI quote: "${widget.field.evidence.trim()}"',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            const SizedBox(height: 16),
            Text(
              'Status on pack',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Found'),
                  selected: _status == FieldStatus.found,
                  onSelected: (_) {
                    setState(() {
                      _status = FieldStatus.found;
                    });
                  },
                ),
                ChoiceChip(
                  label: const Text('Not on pack'),
                  selected: _status == FieldStatus.absent,
                  onSelected: (_) {
                    setState(() {
                      _status = FieldStatus.absent;
                    });
                  },
                ),
                ChoiceChip(
                  label: const Text("Can't read"),
                  selected: _status == FieldStatus.unreadable,
                  onSelected: (_) {
                    setState(() {
                      _status = FieldStatus.unreadable;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _valueController,
              enabled: _status == FieldStatus.found,
              maxLines: null,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Value read from label',
                hintText: 'Enter exact text printed on pack',
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _save,
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
