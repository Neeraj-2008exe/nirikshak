import 'package:nirikshak_client/nirikshak_client.dart';

/// Inserts [incoming] at the top of [existing], deduplicated by `inspectionId`.
///
/// When [activeFilter] is non-null and [incoming.outcome] does not match it,
/// [existing] is returned unchanged.
List<InspectionEvent> mergeLiveEvent(
  List<InspectionEvent> existing,
  InspectionEvent incoming, {
  Outcome? activeFilter,
}) {
  if (activeFilter != null && incoming.outcome != activeFilter) {
    return existing;
  }
  return [
    incoming,
    for (final event in existing)
      if (event.inspectionId != incoming.inspectionId) event,
  ];
}

/// Appends [incoming] page items to [existing], deduplicated by `inspectionId`.
List<InspectionEvent> appendEventsPage(
  List<InspectionEvent> existing,
  List<InspectionEvent> incoming,
) {
  final seen = <int>{
    for (final event in existing) event.inspectionId,
  };
  final result = List<InspectionEvent>.of(existing);
  for (final event in incoming) {
    if (seen.add(event.inspectionId)) {
      result.add(event);
    }
  }
  return result;
}
