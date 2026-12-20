// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/motion.dart';
import '../app/photo_labels.dart';
import '../app/theme.dart';
import '../widgets/flow_widgets.dart';

/// Step 1 of 5: capture inspection context before taking label photographs.
class ContextScreen extends StatefulWidget {
  const ContextScreen({
    super.key,
    required this.store,
    required this.initialContext,
    required this.onChanged,
    required this.onContinue,
  });

  final Store store;
  final InspectionContext initialContext;
  final ValueChanged<InspectionContext> onChanged;
  final ValueChanged<InspectionContext> onContinue;

  @override
  State<ContextScreen> createState() => _ContextScreenState();
}

class _ContextScreenState extends State<ContextScreen> {
  late InspectionContext _ctx;
  late final TextEditingController _locationController;
  late final TextEditingController _shapeController;

  static const _commonShapes = [
    'Pouch',
    'Bottle',
    'Box',
    'Jar',
    'Can',
    'Sachet',
  ];

  @override
  void initState() {
    super.initState();
    _ctx = widget.initialContext;
    _locationController = TextEditingController(text: _ctx.locationText ?? '');
    _shapeController = TextEditingController(
      text: _ctx.packageShape ?? 'Pouch',
    );
  }

  @override
  void dispose() {
    _locationController.dispose();
    _shapeController.dispose();
    super.dispose();
  }

  void _update(InspectionContext next) {
    setState(() => _ctx = next);
    widget.onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
              const StepProgress(current: 0),
              const SizedBox(height: 16),
              Reveal(
                child: Text(
                  'Inspection context',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${widget.store.name} · Helps rules apply only where relevant.',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: Icons.category_outlined,
                title: 'Commodity & premises',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Commodity', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final c in CommodityType.values)
                          ChoiceChip(
                            label: Text(commodityLabel(c)),
                            selected: _ctx.commodity == c,
                            onSelected: (_) =>
                                _update(_ctx.copyWith(commodity: c)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Premises', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final p in PremisesType.values)
                          ChoiceChip(
                            label: Text(premisesLabel(p)),
                            selected: _ctx.premises == p,
                            onSelected: (_) =>
                                _update(_ctx.copyWith(premises: p)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _locationController,
                      decoration: const InputDecoration(
                        labelText: 'Location / shelf notes',
                        hintText: 'e.g. Aisle 3, top shelf',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                      onChanged: (v) =>
                          _update(_ctx.copyWith(locationText: v.trim())),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SectionCard(
                icon: Icons.public_outlined,
                title: 'Origin & package type',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Import status', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final s in ImportStatus.values)
                          ChoiceChip(
                            label: Text(importStatusLabel(s)),
                            selected: _ctx.importStatus == s,
                            onSelected: (_) =>
                                _update(_ctx.copyWith(importStatus: s)),
                          ),
                      ],
                    ),
                    if (_ctx.importStatus == ImportStatus.unknown) ...[
                      const SizedBox(height: 8),
                      Text(
                        'If unknown, import rules show "Needs context" instead of failing.',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Material(
                      type: MaterialType.transparency,
                      child: CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        value: _ctx.ordinaryRetailPackage ?? true,
                        title: const Text('Ordinary retail package'),
                        subtitle: const Text(
                          'Uncheck for industrial/bulk or wholesale packages.',
                        ),
                        onChanged: (v) => _update(
                          _ctx.copyWith(ordinaryRetailPackage: v ?? true),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Packed before sale?', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final t in TriState.values)
                          ChoiceChip(
                            label: Text(triStateLabel(t)),
                            selected: _ctx.packedBeforeSale == t,
                            onSelected: (_) =>
                                _update(_ctx.copyWith(packedBeforeSale: t)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Manufacturer & packer',
                      style: textTheme.labelMedium,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final t in TriState.values)
                          ChoiceChip(
                            label: Text(mfgPackerLabel(t)),
                            selected: _ctx.manufacturerPackerSame == t,
                            onSelected: (_) => _update(
                              _ctx.copyWith(manufacturerPackerSame: t),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Package shape', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final shape in _commonShapes)
                          ChoiceChip(
                            label: Text(shape),
                            selected: _shapeController.text == shape,
                            onSelected: (_) {
                              _shapeController.text = shape;
                              _update(_ctx.copyWith(packageShape: shape));
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _shapeController,
                      decoration: const InputDecoration(
                        labelText: 'Custom shape (optional)',
                        hintText: 'e.g. Cylindrical bottle',
                      ),
                      onChanged: (v) =>
                          _update(_ctx.copyWith(packageShape: v.trim())),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: const BoxDecoration(
              color: AppColors.surfaceCard,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: FilledButton.icon(
              onPressed: () => widget.onContinue(_ctx),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Continue to capture'),
            ),
          ),
        ),
      ],
    );
  }
}
