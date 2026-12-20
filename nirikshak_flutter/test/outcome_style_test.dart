// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/theme.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

void main() {
  group('OutcomeStyle', () {
    test('maps passed outcome accurately', () {
      final style = OutcomeStyle.of(Outcome.passed);
      expect(style.color, const Color(0xFF2E9E6B));
      expect(style.labelEn, 'Passed');
      expect(style.labelHi, 'अनुपालन');
    });

    test('maps potentialNonCompliance outcome accurately', () {
      final style = OutcomeStyle.of(Outcome.potentialNonCompliance);
      expect(style.color, const Color(0xFFD2452F));
      expect(style.labelEn, 'Potential non-compliance');
      expect(style.labelHi, 'संभावित उल्लंघन');
    });

    test('maps evidenceNeeded outcome accurately', () {
      final style = OutcomeStyle.of(Outcome.evidenceNeeded);
      expect(style.color, const Color(0xFFC98F12));
      expect(style.labelEn, 'Additional evidence needed');
      expect(style.labelHi, 'अतिरिक्त साक्ष्य आवश्यक');
    });

    test('maps notApplicable outcome accurately', () {
      final style = OutcomeStyle.of(Outcome.notApplicable);
      expect(style.color, const Color(0xFF7A8494));
      expect(style.labelEn, 'Not applicable');
      expect(style.labelHi, 'लागू नहीं');
    });

    test('never uses forbidden wording', () {
      for (final outcome in Outcome.values) {
        final lower = OutcomeStyle.of(outcome).labelEn.toLowerCase();
        expect(lower.contains('guilty'), isFalse);
        expect(lower.contains('violation'), isFalse);
      }
    });
  });
}
