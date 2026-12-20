import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/motion.dart';
import '../app/theme.dart';
import '../data/dashboard_providers.dart';
import '../data/gallery_notifier.dart';
import '../widgets/flow_widgets.dart';
import '../widgets/gallery_event_card.dart';
import '../widgets/rules_panel.dart';
import 'inspection_detail_screen.dart';

/// Live command dashboard for the projector: KPIs, the live feed, a store
/// risk leaderboard that reorders as scans arrive, and repeat offenders.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({
    super.key,
    required this.district,
    this.isSupervisor = false,
  });

  final String district;

  /// Supervisors see the Publish rules button.
  final bool isSupervisor;

  /// Rows the leaderboard panel shows (the KPIs use every fetched store).
  static const int boardRows = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(galleryProvider);
    final board = ref.watch(leaderboardProvider);
    final offenders = ref.watch(repeatOffendersProvider);

    void open(InspectionEvent e) => Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InspectionDetailScreen(inspectionId: e.inspectionId),
      ),
    );

    final feedPanel = _Panel(
      icon: Icons.bolt_rounded,
      title: 'Live feed',
      trailing: const PulseDot(),
      child: feed.when(
        loading: () => const _PanelLoading(),
        error: (e, _) => _PanelError(
          message: 'Could not load the feed',
          onRetry: () => ref.invalidate(galleryProvider),
        ),
        data: (state) => state.items.isEmpty
            ? const _PanelEmpty(
                icon: Icons.inbox_outlined,
                text: 'No inspections yet. Scans appear here live.',
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                itemCount: state.items.length.clamp(0, 20),
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final e = state.items[i];
                  return Reveal(
                    key: ValueKey(e.inspectionId),
                    index: i,
                    child: GalleryEventCard(
                      event: e,
                      isHighlighted: state.highlightedIds.contains(
                        e.inspectionId,
                      ),
                      onTap: () => open(e),
                    ),
                  );
                },
              ),
      ),
    );

    final boardPanel = _Panel(
      icon: Icons.leaderboard_outlined,
      title: 'Store risk',
      trailing: const SoftPill(text: 'Reorders live'),
      child: board.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: true,
        loading: () => const _PanelLoading(),
        error: (e, _) => _PanelError(
          message: 'Could not load the leaderboard',
          onRetry: () => ref.invalidate(leaderboardProvider),
        ),
        data: (stores) => stores.isEmpty
            ? const _PanelEmpty(
                icon: Icons.storefront_outlined,
                text: 'No stores in this district.',
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: _Leaderboard(stores: stores.take(boardRows).toList()),
              ),
      ),
    );

    final rulesPanel = _Panel(
      icon: Icons.gavel_rounded,
      title: 'Rules',
      child: RulesPanelBody(isSupervisor: isSupervisor),
    );

    final offenderPanel = _Panel(
      icon: Icons.report_gmailerrorred_outlined,
      title: 'Repeat offenders',
      trailing: const SoftPill(text: '2+ officers'),
      child: offenders.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: true,
        loading: () => const _PanelLoading(),
        error: (e, _) => _PanelError(
          message: 'Could not load repeat offenders',
          onRetry: () => ref.invalidate(repeatOffendersProvider),
        ),
        data: (list) => list.isEmpty
            ? const _PanelEmpty(
                icon: Icons.verified_outlined,
                text: 'No barcode has been flagged by two officers yet.',
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                itemCount: list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) => Reveal(
                  key: ValueKey(list[i].gtin),
                  index: i,
                  child: _OffenderCard(offender: list[i]),
                ),
              ),
      ),
    );

    return LayoutBuilder(
      builder: (context, c) {
        final header = Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Header(district: district),
              const SizedBox(height: 14),
              _KpiRow(stores: board.value ?? const [], wide: c.maxWidth >= 720),
              const SizedBox(height: 14),
            ],
          ),
        );

        if (c.maxWidth >= 1100) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              header,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 5, child: feedPanel),
                      const SizedBox(width: 14),
                      Expanded(flex: 4, child: boardPanel),
                      const SizedBox(width: 14),
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(flex: 2, child: offenderPanel),
                            const SizedBox(height: 14),
                            Expanded(flex: 3, child: rulesPanel),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        if (c.maxWidth >= 720) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              header,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: feedPanel),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(flex: 3, child: boardPanel),
                            const SizedBox(height: 14),
                            Expanded(flex: 2, child: offenderPanel),
                            const SizedBox(height: 14),
                            Expanded(flex: 3, child: rulesPanel),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        // Phone: one scrolling column, each panel a fixed height.
        return ListView(
          padding: const EdgeInsets.only(bottom: 16),
          children: [
            header,
            for (final (p, h) in [
              (boardPanel, 560.0),
              (feedPanel, 480.0),
              (offenderPanel, 300.0),
              (rulesPanel, 460.0),
            ]) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(height: h, child: p),
              ),
              const SizedBox(height: 14),
            ],
          ],
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.district});

  final String district;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Command dashboard',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const PulseDot(),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'Live · $district district',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _KpiRow extends StatelessWidget {
  const _KpiRow({required this.stores, required this.wide});

  final List<Store> stores;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final inspections = stores.fold<int>(0, (a, s) => a + s.inspectionCount);
    final flagged = stores.fold<int>(0, (a, s) => a + s.flaggedCount);
    final visited = stores.where((s) => s.inspectionCount > 0).length;
    final rate = inspections == 0 ? 0.0 : flagged * 100 / inspections;

    final tiles = [
      _Kpi(
        Icons.storefront_outlined,
        'Stores inspected',
        visited.toDouble(),
        0,
        '',
      ),
      _Kpi(
        Icons.fact_check_outlined,
        'Inspections',
        inspections.toDouble(),
        0,
        '',
      ),
      _Kpi(Icons.flag_outlined, 'Flagged', flagged.toDouble(), 0, ''),
      _Kpi(Icons.percent_rounded, 'Flag rate', rate, 0, '%'),
    ];

    final children = [
      for (final (i, t) in tiles.indexed)
        Reveal(
          index: i,
          child: _KpiTile(kpi: t),
        ),
    ];
    if (wide) {
      return Row(
        children: [
          for (final (i, w) in children.indexed) ...[
            if (i > 0) const SizedBox(width: 12),
            Expanded(child: w),
          ],
        ],
      );
    }
    return Column(
      children: [
        for (var r = 0; r < children.length; r += 2) ...[
          if (r > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: children[r]),
                const SizedBox(width: 10),
                Expanded(child: children[r + 1]),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Kpi {
  const _Kpi(this.icon, this.label, this.value, this.decimals, this.suffix);

  final IconData icon;
  final String label;
  final double value;
  final int decimals;
  final String suffix;
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({required this.kpi});

  final _Kpi kpi;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.modal),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          IconBadge(icon: kpi.icon, size: 38),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      CountUp(
                        value: kpi.value,
                        decimals: kpi.decimals,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      if (kpi.suffix.isNotEmpty)
                        Text(
                          kpi.suffix,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                Text(
                  kpi.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// White rounded panel with a header row and a body that fills the rest.
class _Panel extends StatelessWidget {
  const _Panel({
    required this.icon,
    required this.title,
    required this.child,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final trailing = this.trailing;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.panel),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
            child: Row(
              children: [
                IconBadge(icon: icon, size: 32),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _PanelLoading extends StatelessWidget {
  const _PanelLoading();

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

class _PanelEmpty extends StatelessWidget {
  const _PanelEmpty({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconBadge(
              icon: icon,
              size: 44,
              color: AppColors.textSecondary,
              background: AppColors.surfaceMuted,
            ),
            const SizedBox(height: 10),
            Text(
              text,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PanelError extends StatelessWidget {
  const _PanelError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

/// Ranked store rows. When the order changes, each row slides to its new
/// place and shows ▲/▼ for a few seconds.
class _Leaderboard extends StatefulWidget {
  const _Leaderboard({required this.stores});

  final List<Store> stores;

  @override
  State<_Leaderboard> createState() => _LeaderboardState();
}

class _LeaderboardState extends State<_Leaderboard> {
  static const double rowHeight = 64;
  static const double gap = 8;

  final Map<int, int> _moves = {};
  Timer? _clear;

  @override
  void didUpdateWidget(covariant _Leaderboard old) {
    super.didUpdateWidget(old);
    final before = {
      for (final (i, s) in old.stores.indexed) s.id!: i,
    };
    var changed = false;
    for (final (i, s) in widget.stores.indexed) {
      final was = before[s.id!];
      if (was != null && was != i) {
        _moves[s.id!] = was - i; // positive = climbed (riskier)
        changed = true;
      }
    }
    if (changed) {
      _clear?.cancel();
      _clear = Timer(const Duration(seconds: 4), () {
        if (mounted) setState(_moves.clear);
      });
    }
  }

  @override
  void dispose() {
    _clear?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stores = widget.stores;
    final maxRisk = stores.fold<double>(
      0,
      (m, s) => s.riskScore > m ? s.riskScore : m,
    );
    final duration = AppMotion.reduced(context)
        ? Duration.zero
        : const Duration(milliseconds: 650);

    return SizedBox(
      height: stores.length * (rowHeight + gap),
      child: Stack(
        children: [
          for (final (i, s) in stores.indexed)
            AnimatedPositioned(
              key: ValueKey(s.id),
              duration: duration,
              curve: AppMotion.ease,
              left: 0,
              right: 0,
              top: i * (rowHeight + gap),
              height: rowHeight,
              child: _BoardRow(
                rank: i + 1,
                store: s,
                share: maxRisk <= 0 ? 0 : s.riskScore / maxRisk,
                move: _moves[s.id!] ?? 0,
              ),
            ),
        ],
      ),
    );
  }
}

class _BoardRow extends StatelessWidget {
  const _BoardRow({
    required this.rank,
    required this.store,
    required this.share,
    required this.move,
  });

  final int rank;
  final Store store;
  final double share;
  final int move;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final risk = RiskColors.forScore(store.riskScore);
    final top = rank <= 3;

    return AnimatedContainer(
      duration: AppMotion.sheet,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: move > 0 ? AppColors.brand50 : AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: move > 0 ? AppColors.brand500 : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: top ? AppColors.brand700 : AppColors.surfaceMuted,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$rank',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: top ? AppColors.onAccent : AppColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  store.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: SizedBox(
                    height: 6,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const ColoredBox(color: AppColors.surfaceMuted),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: share),
                          duration: const Duration(milliseconds: 800),
                          curve: AppMotion.ease,
                          builder: (context, v, _) => FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: v.clamp(0, 1),
                            child: ColoredBox(color: risk.foreground),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 22,
            child: AnimatedSwitcher(
              duration: AppMotion.popover,
              transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
              child: move == 0
                  ? const SizedBox.shrink()
                  : Icon(
                      move > 0
                          ? Icons.arrow_drop_up_rounded
                          : Icons.arrow_drop_down_rounded,
                      key: ValueKey(move > 0),
                      size: 26,
                      color: move > 0
                          ? AppColors.outcomeNonCompliance
                          : AppColors.outcomePassed,
                      semanticLabel: move > 0 ? 'Moved up' : 'Moved down',
                    ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: risk.background,
              borderRadius: BorderRadius.circular(999),
            ),
            child: CountUp(
              value: store.riskScore,
              decimals: 1,
              style: textTheme.labelMedium?.copyWith(
                color: risk.foreground,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OffenderCard extends StatelessWidget {
  const _OffenderCard({required this.offender});

  final RepeatOffender offender;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.outcomeNonComplianceBg,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: AppColors.outcomeNonCompliance.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconBadge(
            icon: Icons.qr_code_2_rounded,
            size: 36,
            color: AppColors.outcomeNonCompliance,
            background: AppColors.surfaceCard,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  offender.brand,
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  offender.gtin,
                  style: textTheme.labelSmall?.copyWith(
                    fontFamily: 'monospace',
                    color: AppColors.textSecondary,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    SoftPill(
                      text: '${offender.flaggedCount} flags',
                      icon: Icons.flag_outlined,
                      color: AppColors.outcomeNonCompliance,
                      background: AppColors.surfaceCard,
                    ),
                    SoftPill(
                      text: '${offender.officerCount} officers',
                      icon: Icons.badge_outlined,
                      background: AppColors.surfaceCard,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
