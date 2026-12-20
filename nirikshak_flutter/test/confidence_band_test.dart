import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/confidence_band.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

LabelField _buildField({
  FieldStatus status = FieldStatus.found,
  double confidence = 0.90,
  bool officerVerified = false,
}) {
  return LabelField(
    key: 'mrp',
    status: status,
    value: '₹50.00',
    confidence: confidence,
    evidence: 'MRP ₹50.00',
    source: 'printed',
    officerVerified: officerVerified,
  );
}

void main() {
  group('confidenceBandFor', () {
    test('returns reliable when officerVerified even with low confidence', () {
      final field = _buildField(
        status: FieldStatus.unreadable,
        confidence: 0.1,
        officerVerified: true,
      );

      expect(
        confidenceBandFor(field, imageUsable: false),
        ConfidenceBand.reliable,
      );
    });

    test('returns unreadable when imageUsable is false', () {
      final field = _buildField(confidence: 0.99);

      expect(
        confidenceBandFor(field, imageUsable: false),
        ConfidenceBand.unreadable,
      );
    });

    test('returns unreadable when status is unreadable', () {
      final field = _buildField(
        status: FieldStatus.unreadable,
        confidence: 0.95,
      );

      expect(confidenceBandFor(field), ConfidenceBand.unreadable);
    });

    test('returns unreadable below 0.60', () {
      expect(
        confidenceBandFor(_buildField(confidence: 0.59)),
        ConfidenceBand.unreadable,
      );
    });

    test('returns tentative from 0.60 up to below 0.85', () {
      expect(
        confidenceBandFor(_buildField(confidence: 0.60)),
        ConfidenceBand.tentative,
      );
      expect(
        confidenceBandFor(_buildField(confidence: 0.849)),
        ConfidenceBand.tentative,
      );
    });

    test('returns reliable at or above 0.85', () {
      expect(
        confidenceBandFor(_buildField(confidence: 0.85)),
        ConfidenceBand.reliable,
      );
      expect(
        confidenceBandFor(_buildField(confidence: 1.0)),
        ConfidenceBand.reliable,
      );
    });
  });
}
