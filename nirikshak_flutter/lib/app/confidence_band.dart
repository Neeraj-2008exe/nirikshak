import 'package:nirikshak_client/nirikshak_client.dart';

/// Confidence bands matching the server rules engine (`rule_engine.dart`).
enum ConfidenceBand {
  reliable,
  tentative,
  unreadable,
}

/// Minimum confidence for a reading to be treated as reliable.
const double kReliableConfidenceAt = 0.85;

/// Confidence below this threshold is treated as unreadable.
const double kUnreadableConfidenceBelow = 0.60;

/// Computes the [ConfidenceBand] for [field], matching server rules exactly:
/// 1. Officer-verified readings are always [ConfidenceBand.reliable].
/// 2. Unusable images, [FieldStatus.unreadable], or confidence below 0.60
///    are [ConfidenceBand.unreadable].
/// 3. Confidence below 0.85 is [ConfidenceBand.tentative].
/// 4. Everything else is [ConfidenceBand.reliable].
ConfidenceBand confidenceBandFor(
  LabelField field, {
  bool imageUsable = true,
}) {
  if (field.officerVerified) {
    return ConfidenceBand.reliable;
  }
  if (!imageUsable ||
      field.status == FieldStatus.unreadable ||
      field.confidence < kUnreadableConfidenceBelow) {
    return ConfidenceBand.unreadable;
  }
  if (field.confidence < kReliableConfidenceAt) {
    return ConfidenceBand.tentative;
  }
  return ConfidenceBand.reliable;
}
