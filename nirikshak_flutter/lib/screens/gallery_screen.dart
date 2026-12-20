// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../app/motion.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../data/gallery_notifier.dart';
import '../widgets/error_state_view.dart';
import '../widgets/gallery_event_card.dart';
import '../widgets/gallery_list_skeleton.dart';
import '../widgets/outcome_filter_bar.dart';
import '../widgets/reconnecting_pill.dart';
import 'inspection_detail_screen.dart';

/// Gallery tab with outcome filter chips, live feed updates, and pagination.
class GalleryScreen extends ConsumerStatefulWidget {
  const GalleryScreen({super.key, this.onEventTap});

  /// Optional tap override used in widget tests.
  final ValueChanged<InspectionEvent>? onEventTap;

  @override
  ConsumerState<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends ConsumerState<GalleryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 240) {
      ref.read(galleryProvider.notifier).loadMore();
    }
  }

  void _openEvent(InspectionEvent event) {
    final override = widget.onEventTap;
    if (override != null) {
      override(event);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            InspectionDetailScreen(inspectionId: event.inspectionId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedFilter = ref.watch(galleryFilterProvider);
    final galleryAsync = ref.watch(galleryProvider);
    final isReconnecting = ref.watch(liveFeedReconnectingProvider);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutcomeFilterBar(
          selected: selectedFilter,
          onSelected: (outcome) {
            ref.read(galleryFilterProvider.notifier).select(outcome);
          },
        ),
        if (!isReconnecting)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Row(
              children: [
                const PulseDot(),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Live · new inspections appear here',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (isReconnecting)
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ReconnectingPill(),
            ),
          ),
        Expanded(
          child: galleryAsync.when(
            loading: () => const GalleryListSkeleton(),
            error: (error, _) => ErrorStateView(
              title: 'Could not load inspections',
              message: '$error',
              onRetry: () => ref.invalidate(galleryProvider),
            ),
            data: (state) {
              if (state.items.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () => ref.read(galleryProvider.notifier).refresh(),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(24),
                    children: [
                      const SizedBox(height: 48),
                      Icon(
                        Icons.photo_library_outlined,
                        size: 48,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        selectedFilter == null
                            ? 'No inspections yet. Start from the Inspect tab.'
                            : 'No inspections match this filter.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      if (selectedFilter != null) ...[
                        const SizedBox(height: 16),
                        Center(
                          child: OutlinedButton(
                            onPressed: () {
                              ref
                                  .read(galleryFilterProvider.notifier)
                                  .select(null);
                            },
                            child: const Text('Show all'),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }

              final extraSlots =
                  (state.isLoadingMore || state.loadMoreError != null) ? 1 : 0;

              return RefreshIndicator(
                onRefresh: () => ref.read(galleryProvider.notifier).refresh(),
                child: ListView.separated(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: state.items.length + extraSlots,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    if (index >= state.items.length) {
                      if (state.loadMoreError != null) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Center(
                            child: OutlinedButton.icon(
                              onPressed: () =>
                                  ref.read(galleryProvider.notifier).loadMore(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry loading more'),
                            ),
                          ),
                        );
                      }
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final event = state.items[index];
                    return Reveal(
                      key: ValueKey(event.inspectionId),
                      index: index,
                      child: GalleryEventCard(
                        event: event,
                        isHighlighted: state.highlightedIds.contains(
                          event.inspectionId,
                        ),
                        onTap: () => _openEvent(event),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
