import 'dart:convert';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/motion.dart';
import '../app/theme.dart';
import '../data/dashboard_providers.dart';
import '../data/providers.dart';
import 'flow_widgets.dart';

/// Active rule version, its rules, past versions, and (for supervisors) the
/// Publish button. Past inspections keep the version they were judged under.
class RulesPanelBody extends ConsumerWidget {
  const RulesPanelBody({super.key, required this.isSupervisor});

  final bool isSupervisor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeRulesProvider);
    final history = ref.watch(ruleHistoryProvider).value ?? const [];
    final textTheme = Theme.of(context).textTheme;

    return active.when(
      skipLoadingOnRefresh: true,
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(
        child: TextButton.icon(
          onPressed: () => ref.invalidate(activeRulesProvider),
          icon: const Icon(Icons.refresh),
          label: const Text('Could not load rules. Retry'),
        ),
      ),
      data: (set) {
        final rules = set.rules ?? const <RuleDef>[];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: Row(
                children: [
                  AnimatedSwitcher(
                    duration: AppMotion.sheet,
                    transitionBuilder: (c, a) =>
                        ScaleTransition(scale: a, child: c),
                    child: Container(
                      key: ValueKey(set.version),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.brand700,
                        borderRadius: BorderRadius.circular(AppRadius.card),
                        boxShadow: AppShadows.glow,
                      ),
                      child: Text(
                        'v${set.version}',
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.onAccent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          set.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                        Text(
                          'By ${set.publishedBy} · ${_date(set.publishedAt)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (history.length > 1)
              SizedBox(
                height: 30,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  children: [
                    for (final h in history) ...[
                      SoftPill(
                        text: 'v${h.version}${h.active ? ' · active' : ''}',
                        icon: h.active ? Icons.check_circle : Icons.history,
                        color: h.active
                            ? AppColors.outcomePassed
                            : AppColors.textSecondary,
                        background: h.active
                            ? AppColors.outcomePassedBg
                            : AppColors.surfaceMuted,
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: 6),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                itemCount: rules.length,
                separatorBuilder: (_, _) => const SizedBox(height: 6),
                itemBuilder: (context, i) => Reveal(
                  key: ValueKey('${set.version}-${rules[i].code}'),
                  index: i,
                  child: _RuleRow(rule: rules[i]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: isSupervisor
                  ? FilledButton.icon(
                      onPressed: () => _openPublish(context, ref, set),
                      icon: const Icon(Icons.publish_rounded),
                      label: Text('Publish v${set.version + 1}'),
                    )
                  : Text(
                      'Only a supervisor can publish a new version.',
                      textAlign: TextAlign.center,
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _openPublish(
    BuildContext context,
    WidgetRef ref,
    RuleSet set,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final published = await showModalBottomSheet<RuleSet>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => PublishRulesSheet(current: set),
    );
    if (published == null) return;
    ref
      ..invalidate(activeRulesProvider)
      ..invalidate(ruleHistoryProvider);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Rules v${published.version} published. New scans use it; '
          'past results keep their version.',
        ),
      ),
    );
  }

  static String _date(DateTime d) {
    final l = d.toLocal();
    const m = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${l.day} ${m[l.month - 1]} ${l.year}';
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.rule});

  final RuleDef rule;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final summary = _summary(rule.paramsJson);
    return AnimatedOpacity(
      duration: AppMotion.popover,
      opacity: rule.enabled ? 1 : 0.5,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(AppRadius.input),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              padding: const EdgeInsets.symmetric(vertical: 3),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(AppRadius.chip),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(
                rule.code,
                style: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.brand700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    rule.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    summary == null
                        ? rule.legalRef
                        : '${rule.legalRef} · $summary',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              rule.enabled ? Icons.toggle_on : Icons.toggle_off_outlined,
              color: rule.enabled
                  ? AppColors.outcomePassed
                  : AppColors.textSecondary,
              semanticLabel: rule.enabled ? 'On' : 'Off',
            ),
          ],
        ),
      ),
    );
  }

  static String? _summary(String json) {
    final Object? p;
    try {
      p = jsonDecode(json);
    } on FormatException {
      return null;
    }
    if (p is! Map || p.isEmpty) return null;
    if (p['qualifiers'] is List) {
      return '${(p['qualifiers'] as List).length} qualifier words';
    }
    if (p['failOnAbsent'] is bool) {
      return p['failOnAbsent'] == true
          ? 'missing = flag'
          : 'missing = evidence';
    }
    return null;
  }
}

/// Edits the parameters the demo cares about, then publishes the next
/// version. Pops with the published [RuleSet].
class PublishRulesSheet extends ConsumerStatefulWidget {
  const PublishRulesSheet({super.key, required this.current});

  final RuleSet current;

  @override
  ConsumerState<PublishRulesSheet> createState() => _PublishRulesSheetState();
}

class _PublishRulesSheetState extends ConsumerState<PublishRulesSheet> {
  late final TextEditingController _title = TextEditingController(
    text: 'Rules v${widget.current.version + 1}',
  );
  final _newWord = TextEditingController();
  late List<String> _qualifiers;
  late bool _failOnAbsent;
  late Map<String, bool> _enabled;
  bool _busy = false;
  String? _error;

  List<RuleDef> get _rules => widget.current.rules ?? const [];

  Map<String, dynamic> _params(String code) {
    final r = _rules.where((r) => r.code == code).firstOrNull;
    if (r == null) return {};
    try {
      final p = jsonDecode(r.paramsJson);
      return p is Map<String, dynamic> ? p : {};
    } on FormatException {
      return {};
    }
  }

  @override
  void initState() {
    super.initState();
    _qualifiers = List<String>.from(
      (_params('R5')['qualifiers'] as List?) ?? const [],
    );
    _failOnAbsent = _params('R11')['failOnAbsent'] == true;
    _enabled = {for (final r in _rules) r.code: r.enabled};
  }

  @override
  void dispose() {
    _title.dispose();
    _newWord.dispose();
    super.dispose();
  }

  void _addWord(String w) {
    final word = w.trim().toLowerCase();
    if (word.isEmpty || _qualifiers.contains(word)) return;
    setState(() => _qualifiers.add(word));
    _newWord.clear();
  }

  /// The two changes the plan's demo publishes as v2.
  void _applyDemoChanges() {
    _addWord('कम से कम');
    setState(() => _failOnAbsent = true);
  }

  Future<void> _publish() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final params = <String, String>{};
    final r5 = _params('R5');
    if (_rules.any((r) => r.code == 'R5')) {
      params['R5'] = jsonEncode({...r5, 'qualifiers': _qualifiers});
    }
    if (_rules.any((r) => r.code == 'R11')) {
      params['R11'] = jsonEncode({
        ..._params('R11'),
        'failOnAbsent': _failOnAbsent,
      });
    }
    final enabled = {
      for (final r in _rules)
        if (_enabled[r.code] != r.enabled) r.code: _enabled[r.code]!,
    };
    try {
      final set = await ref
          .read(repositoryProvider)
          .publishRules(_title.text, params, enabled);
      if (mounted) Navigator.of(context).pop(set);
    } catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = 'Could not publish: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final next = widget.current.version + 1;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            Text(
              'Publish rules v$next',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Every phone uses v$next for its next scan. Results already '
              'given keep v${widget.current.version}.',
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: _busy ? null : _applyDemoChanges,
                icon: const Icon(Icons.auto_fix_high_rounded, size: 18),
                label: const Text('Fill in the v2 demo changes'),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _title,
              enabled: !_busy,
              maxLength: 120,
              decoration: const InputDecoration(labelText: 'Version title'),
            ),
            const SizedBox(height: 6),
            SectionCard(
              icon: Icons.translate_rounded,
              title: 'R5 · Qualifier words',
              subtitle: 'Words that may not sit next to the net quantity',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final w in _qualifiers)
                        InputChip(
                          label: Text(w),
                          onDeleted: _busy
                              ? null
                              : () => setState(() => _qualifiers.remove(w)),
                        ).animate().fadeIn(duration: AppMotion.popover),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _newWord,
                    enabled: !_busy,
                    onSubmitted: _addWord,
                    decoration: InputDecoration(
                      hintText: 'Add a word, e.g. कम से कम',
                      suffixIcon: IconButton(
                        tooltip: 'Add word',
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => _addWord(_newWord.text),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SectionCard(
              icon: Icons.price_change_outlined,
              title: 'R11 · Unit sale price',
              subtitle: 'What happens when it is missing',
              child: Material(
                type: MaterialType.transparency,
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _failOnAbsent,
                  onChanged: _busy
                      ? null
                      : (v) => setState(() => _failOnAbsent = v),
                  title: Text(
                    _failOnAbsent
                        ? 'Flag as potential non-compliance'
                        : 'Ask for evidence',
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Material(
              type: MaterialType.transparency,
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: const Text('Switch rules on or off'),
                children: [
                  for (final r in _rules)
                    SwitchListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      value: _enabled[r.code] ?? true,
                      onChanged: _busy
                          ? null
                          : (v) => setState(() => _enabled[r.code] = v),
                      title: Text('${r.code} · ${r.title}'),
                    ),
                ],
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.outcomeNonCompliance,
                ),
              ),
            ],
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: _busy ? null : _publish,
              icon: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.brand700,
                      ),
                    )
                  : const Icon(Icons.publish_rounded),
              label: Text(_busy ? 'Publishing…' : 'Publish v$next'),
            ),
          ],
        ),
      ),
    );
  }
}
