import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/backoff.dart';
import 'package:nirikshak/app/event_merge.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

InspectionEvent _event(int id, Outcome outcome, {String storeName = 'Store'}) {
  return InspectionEvent(
    inspectionId: id,
    storeId: 1,
    storeName: storeName,
    officerName: 'Asha Patil',
    outcome: outcome,
    flaggedRuleCodes: outcome == Outcome.potentialNonCompliance
        ? const ['R8']
        : const [],
    storeRiskScore: 3.0,
    ruleSetVersion: 1,
    createdAt: DateTime.utc(2026, 12, 19, 10, 0),
  );
}

void main() {
  group('backoffDelay', () {
    test('follows 1s, 2s, 4s, 8s, capped at 15s', () {
      expect(backoffDelay(-1), const Duration(seconds: 1));
      expect(backoffDelay(0), const Duration(seconds: 1));
      expect(backoffDelay(1), const Duration(seconds: 2));
      expect(backoffDelay(2), const Duration(seconds: 4));
      expect(backoffDelay(3), const Duration(seconds: 8));
      expect(backoffDelay(4), const Duration(seconds: 15));
      expect(backoffDelay(5), const Duration(seconds: 15));
      expect(backoffDelay(20), const Duration(seconds: 15));
    });
  });

  group('mergeLiveEvent', () {
    test('prepends new event to top', () {
      final existing = [
        _event(2, Outcome.passed),
        _event(1, Outcome.evidenceNeeded),
      ];
      final incoming = _event(3, Outcome.potentialNonCompliance);

      final merged = mergeLiveEvent(existing, incoming);
      expect(merged.map((e) => e.inspectionId).toList(), [3, 2, 1]);
    });

    test('deduplicates by inspectionId and moves updated event to top', () {
      final existing = [
        _event(2, Outcome.passed),
        _event(1, Outcome.evidenceNeeded, storeName: 'Old Name'),
      ];
      final incoming = _event(1, Outcome.passed, storeName: 'Updated Name');

      final merged = mergeLiveEvent(existing, incoming);
      expect(merged.map((e) => e.inspectionId).toList(), [1, 2]);
      expect(merged.first.storeName, 'Updated Name');
    });

    test('ignores event that does not match active filter', () {
      final existing = [_event(1, Outcome.passed)];
      final incoming = _event(2, Outcome.potentialNonCompliance);

      final merged = mergeLiveEvent(
        existing,
        incoming,
        activeFilter: Outcome.passed,
      );
      expect(identical(merged, existing), isTrue);
    });

    test('appendEventsPage deduplicates across page boundaries', () {
      final existing = [
        _event(3, Outcome.passed),
        _event(2, Outcome.passed),
      ];
      final page = [
        _event(2, Outcome.passed),
        _event(1, Outcome.passed),
      ];

      final combined = appendEventsPage(existing, page);
      expect(combined.map((e) => e.inspectionId).toList(), [3, 2, 1]);
    });
  });
}
