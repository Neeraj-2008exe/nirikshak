import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import 'gallery_notifier.dart';
import 'providers.dart';

/// Stores fetched for the leaderboard (KPIs use all; the panel shows 8).
const int leaderboardSize = 50;

/// Store risk leaderboard. Refetches whenever a live inspection arrives,
/// so the ranking reorders on screen as officers scan.
final leaderboardProvider = FutureProvider<List<Store>>((ref) {
  ref.listen(liveFeedProvider, (_, next) {
    if (next.hasValue) ref.invalidateSelf();
  });
  return ref.watch(repositoryProvider).leaderboard(leaderboardSize);
});

/// Barcodes flagged by two or more officers. Also refreshes on live events.
final repeatOffendersProvider = FutureProvider<List<RepeatOffender>>((ref) {
  ref.listen(liveFeedProvider, (_, next) {
    if (next.hasValue) ref.invalidateSelf();
  });
  return ref.watch(repositoryProvider).repeatOffenders();
});

/// The active rule set, with its rules.
final activeRulesProvider = FutureProvider<RuleSet>(
  (ref) => ref.watch(repositoryProvider).activeRules(),
);

/// Published rule versions, newest first.
final ruleHistoryProvider = FutureProvider<List<RuleSet>>(
  (ref) => ref.watch(repositoryProvider).ruleHistory(),
);
