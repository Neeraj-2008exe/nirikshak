import 'package:intl/intl.dart';

/// Formats [timestamp] as a concise relative string (e.g. "5 min ago"),
/// falling back to an `intl` short date for older entries.
String formatRelativeTime(DateTime timestamp, {DateTime? now}) {
  final reference = (now ?? DateTime.now()).toUtc();
  final target = timestamp.toUtc();
  final diff = reference.difference(target);

  if (diff.isNegative || diff.inSeconds < 45) {
    return 'Just now';
  }
  if (diff.inMinutes < 60) {
    final minutes = diff.inMinutes < 1 ? 1 : diff.inMinutes;
    return '$minutes min ago';
  }
  if (diff.inHours < 24) {
    final hours = diff.inHours;
    return hours == 1 ? '1 hr ago' : '$hours hr ago';
  }
  if (diff.inDays < 7) {
    final days = diff.inDays;
    return days == 1 ? '1 day ago' : '$days days ago';
  }
  return DateFormat('d MMM').format(timestamp.toLocal());
}
