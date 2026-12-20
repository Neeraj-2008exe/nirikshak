import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/backoff.dart';
import '../app/event_merge.dart';
import 'providers.dart';

/// Page size requested from `inspection.gallery`.
const int kGalleryPageSize = 20;

/// Duration to highlight newly arrived live events in the gallery.
const Duration kLiveHighlightDuration = Duration(seconds: 2);

/// State of the paginated, live-updating inspection gallery.
final class GalleryState {
  const GalleryState({
    required this.items,
    required this.filter,
    required this.hasMore,
    required this.isLoadingMore,
    required this.highlightedIds,
    this.loadMoreError,
  });

  final List<InspectionEvent> items;
  final Outcome? filter;
  final bool hasMore;
  final bool isLoadingMore;
  final Set<int> highlightedIds;
  final String? loadMoreError;

  GalleryState copyWith({
    List<InspectionEvent>? items,
    Outcome? filter,
    bool clearFilter = false,
    bool? hasMore,
    bool? isLoadingMore,
    Set<int>? highlightedIds,
    String? loadMoreError,
    bool clearLoadMoreError = false,
  }) {
    return GalleryState(
      items: items ?? this.items,
      filter: clearFilter ? null : (filter ?? this.filter),
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      highlightedIds: highlightedIds ?? this.highlightedIds,
      loadMoreError: clearLoadMoreError
          ? null
          : (loadMoreError ?? this.loadMoreError),
    );
  }
}

/// Manages the active outcome filter on the Gallery tab.
class GalleryFilterNotifier extends Notifier<Outcome?> {
  @override
  Outcome? build() => null;

  void select(Outcome? outcome) {
    state = outcome;
  }
}

/// Selected outcome filter (`null` means "All").
final galleryFilterProvider = NotifierProvider<GalleryFilterNotifier, Outcome?>(
  GalleryFilterNotifier.new,
);

/// Tracks whether the live feed stream is currently reconnecting.
class LiveFeedReconnectingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setReconnecting(bool value) {
    if (state != value) {
      state = value;
    }
  }
}

/// `true` while the live feed is waiting to reconnect after an error/close.
final liveFeedReconnectingProvider =
    NotifierProvider<LiveFeedReconnectingNotifier, bool>(
      LiveFeedReconnectingNotifier.new,
    );

/// Live stream over `dashboard.liveFeed()` with exponential backoff reconnect
/// (1 s, 2 s, 4 s, 8 s, max 15 s).
final liveFeedProvider = StreamProvider<InspectionEvent>((ref) {
  final repo = ref.watch(repositoryProvider);
  final reconnectingNotifier = ref.read(liveFeedReconnectingProvider.notifier);
  final controller = StreamController<InspectionEvent>();
  StreamSubscription<InspectionEvent>? subscription;
  Timer? reconnectTimer;
  var attempt = 0;
  var cancelled = false;

  void setReconnectingAsync(bool value) {
    if (cancelled) {
      return;
    }
    Future.microtask(() {
      if (!cancelled) {
        reconnectingNotifier.setReconnecting(value);
      }
    });
  }

  late final void Function() connect;

  void scheduleReconnect() {
    if (cancelled) {
      return;
    }
    setReconnectingAsync(true);
    final delay = backoffDelay(attempt);
    attempt++;
    reconnectTimer?.cancel();
    reconnectTimer = Timer(delay, connect);
  }

  connect = () {
    if (cancelled) {
      return;
    }
    subscription?.cancel();
    try {
      final stream = repo.liveFeed();
      subscription = stream.listen(
        (event) {
          attempt = 0;
          setReconnectingAsync(false);
          if (!controller.isClosed) {
            controller.add(event);
          }
        },
        onError: (Object error, StackTrace stackTrace) {
          scheduleReconnect();
        },
        onDone: scheduleReconnect,
      );
      setReconnectingAsync(false);
    } catch (_) {
      scheduleReconnect();
    }
  };

  connect();

  ref.onDispose(() {
    cancelled = true;
    reconnectTimer?.cancel();
    unawaited(subscription?.cancel());
    unawaited(controller.close());
  });

  return controller.stream;
});

/// Async gallery list supporting filtering, infinite scroll, and live updates.
class GalleryNotifier extends AsyncNotifier<GalleryState> {
  final Map<int, Timer> _highlightTimers = {};

  @override
  Future<GalleryState> build() async {
    ref.onDispose(_cancelHighlightTimers);
    final filter = ref.watch(galleryFilterProvider);
    final repo = ref.watch(repositoryProvider);

    ref.listen<AsyncValue<InspectionEvent>>(liveFeedProvider, (_, next) {
      final event = next.asData?.value;
      if (event != null) {
        _insertLiveEvent(event);
      }
    });

    final page = await repo.gallery(null, filter, kGalleryPageSize, 0);
    return GalleryState(
      items: page,
      filter: filter,
      hasMore: page.length >= kGalleryPageSize,
      isLoadingMore: false,
      highlightedIds: const {},
    );
  }

  /// Loads the next page when the user scrolls near the bottom.
  Future<void> loadMore() async {
    final current = state.asData?.value;
    if (current == null || !current.hasMore || current.isLoadingMore) {
      return;
    }

    state = AsyncData(
      current.copyWith(isLoadingMore: true, clearLoadMoreError: true),
    );

    try {
      final repo = ref.read(repositoryProvider);
      final page = await repo.gallery(
        null,
        current.filter,
        kGalleryPageSize,
        current.items.length,
      );
      final latest = state.asData?.value ?? current;
      state = AsyncData(
        latest.copyWith(
          items: appendEventsPage(latest.items, page),
          hasMore: page.length >= kGalleryPageSize,
          isLoadingMore: false,
          clearLoadMoreError: true,
        ),
      );
    } catch (error) {
      final latest = state.asData?.value ?? current;
      state = AsyncData(
        latest.copyWith(
          isLoadingMore: false,
          loadMoreError: '$error',
        ),
      );
    }
  }

  /// Reloads the first page from the server.
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  void _insertLiveEvent(InspectionEvent event) {
    final current = state.asData?.value;
    if (current == null) {
      return;
    }
    final merged = mergeLiveEvent(
      current.items,
      event,
      activeFilter: current.filter,
    );
    if (identical(merged, current.items)) {
      return;
    }

    final nextHighlights = {...current.highlightedIds, event.inspectionId};
    state = AsyncData(
      current.copyWith(items: merged, highlightedIds: nextHighlights),
    );

    _highlightTimers[event.inspectionId]?.cancel();
    _highlightTimers[event.inspectionId] = Timer(kLiveHighlightDuration, () {
      _highlightTimers.remove(event.inspectionId);
      final latest = state.asData?.value;
      if (latest == null ||
          !latest.highlightedIds.contains(event.inspectionId)) {
        return;
      }
      final updated = Set<int>.of(latest.highlightedIds)
        ..remove(event.inspectionId);
      state = AsyncData(latest.copyWith(highlightedIds: updated));
    });
  }

  void _cancelHighlightTimers() {
    for (final timer in _highlightTimers.values) {
      timer.cancel();
    }
    _highlightTimers.clear();
  }
}

/// Paginated, live-updating gallery provider.
final galleryProvider = AsyncNotifierProvider<GalleryNotifier, GalleryState>(
  GalleryNotifier.new,
);

/// Fetches a full [InspectionResult] for read-only viewing from the gallery.
final inspectionDetailProvider = FutureProvider.family<InspectionResult, int>((
  ref,
  inspectionId,
) {
  return ref.watch(repositoryProvider).get(inspectionId);
});
