import 'package:nirikshak_server/src/rules/rule_engine.dart';
import 'package:test/test.dart';

FieldReading found(
  String key,
  String value, {
  double c = 0.95,
  String ev = '',
}) => FieldReading(
  key: key,
  status: 'found',
  value: value,
  confidence: c,
  evidence: ev.isEmpty ? value : ev,
  source: 'printed',
);

/// A pack that should pass every rule: 500 g biscuits, ₹40.
List<FieldReading> goodPack() => [
  found(
    'manufacturer_name_address',
    'Sunrise Foods Pvt Ltd, Plot 4, MIDC, Pune 411019',
  ),
  found('brand', 'CrunchO'),
  found('generic_name', 'Cream biscuits'),
  found('net_quantity', '500 g'),
  found('mrp', '₹40.00', ev: 'MRP ₹40.00 (incl. of all taxes)'),
  found('mfg_date', '2026-10'),
  found('unit_sale_price', '₹8.00 per 100 g', ev: 'USP ₹8.00 per 100 g'),
  found('consumer_care_phone', '1800 123 4567'),
  found('consumer_care_email', 'care@sunrisefoods.in'),
  found('consumer_care_address', 'Plot 4, MIDC, Pune 411019'),
  found('gtin', '4006381333931'),
];

final now = DateTime(2026, 12, 19);
const engine = RuleEngine();

RuleResult byCode(List<RuleResult> rs, String code) =>
    rs.firstWhere((r) => r.code == code);

void main() {
  group('helpers', () {
    test('MPE bands follow First Schedule Table I', () {
      expect(maxPermissibleError(50), closeTo(4.5, 1e-9)); // 9 % of 50
      expect(maxPermissibleError(100), 4.5);
      expect(maxPermissibleError(250), 9);
      expect(maxPermissibleError(500), closeTo(15, 1e-9)); // 3 % of 500
      expect(maxPermissibleError(1000), 15);
      expect(maxPermissibleError(2000), closeTo(30, 1e-9)); // 1.5 %
    });

    test('EAN-13 check digit', () {
      expect(isValidEan13('4006381333931'), isTrue);
      expect(isValidEan13('4006381333932'), isFalse);
      expect(isValidEan13('12345'), isFalse);
    });

    test('quantity and money parsing', () {
      expect(parseQuantity('1.5 kg')!.qty, 1500);
      expect(parseQuantity('200ml')!.qty, 200);
      expect(parseQuantity('500 gms')!.standardUnit, isFalse);
      expect(parseMoney('Rs. 1,250.50'), 1250.5);
      expect(parseMonth('10/2026'), DateTime(2026, 10));
    });
  });

  group('rules v1', () {
    test('a fully compliant pack passes', () {
      final rs = engine.evaluate(
        goodPack(),
        const [],
        PackContext(now: now, packFullyVisible: true),
        defaultRulesV1,
      );
      final bad = rs.where(
        (r) =>
            r.outcome == RuleOutcome.potentialNonCompliance ||
            r.outcome == RuleOutcome.evidenceNeeded,
      );
      expect(
        bad,
        isEmpty,
        reason: bad.map((r) => '${r.code}: ${r.message}').join('\n'),
      );
      expect(RuleEngine.overall(rs), RuleOutcome.passed);
    });

    test('R8: ₹55 sticker over printed ₹40 is a potential non-compliance', () {
      final rs = engine.evaluate(
        goodPack(),
        const [
          StickerReading(
            coversField: 'mrp',
            stickerMrp: '₹55',
            underlyingMrp: '₹40',
            originalVisible: true,
          ),
        ],
        PackContext(now: now),
        defaultRulesV1,
      );
      expect(byCode(rs, 'R8').outcome, RuleOutcome.potentialNonCompliance);
      expect(RuleEngine.overall(rs), RuleOutcome.potentialNonCompliance);
    });

    test('R8: sticker hiding the original MRP fails; lower sticker passes', () {
      RuleOutcome run(StickerReading s) => byCode(
        engine.evaluate(goodPack(), [s], PackContext(now: now), defaultRulesV1),
        'R8',
      ).outcome;
      expect(
        run(
          const StickerReading(
            coversField: 'mrp',
            stickerMrp: '₹35',
            underlyingMrp: '',
            originalVisible: false,
          ),
        ),
        RuleOutcome.potentialNonCompliance,
      );
      expect(
        run(
          const StickerReading(
            coversField: 'mrp',
            stickerMrp: '₹35',
            underlyingMrp: '₹40',
            originalVisible: true,
          ),
        ),
        RuleOutcome.passed,
      );
    });

    test('absent field is evidenceNeeded unless the whole pack was seen', () {
      final pack = goodPack()..removeWhere((f) => f.key == 'mfg_date');
      pack.add(
        const FieldReading(key: 'mfg_date', status: 'absent', confidence: 0.95),
      );
      final partial = engine.evaluate(
        pack,
        const [],
        PackContext(now: now),
        defaultRulesV1,
      );
      expect(byCode(partial, 'R9').outcome, RuleOutcome.evidenceNeeded);
      final full = engine.evaluate(
        pack,
        const [],
        PackContext(now: now, packFullyVisible: true),
        defaultRulesV1,
      );
      expect(byCode(full, 'R9').outcome, RuleOutcome.potentialNonCompliance);
    });

    test('tentative confidence never fails a pack', () {
      final pack = goodPack()..removeWhere((f) => f.key == 'mrp');
      pack.add(found('mrp', '₹40.00', c: 0.7, ev: 'MRP ₹40.00'));
      final rs = engine.evaluate(
        pack,
        const [],
        PackContext(now: now),
        defaultRulesV1,
      );
      expect(byCode(rs, 'R7').outcome, RuleOutcome.evidenceNeeded);
    });

    test('officer verification lifts a low-confidence reading to reliable', () {
      final pack = goodPack()..removeWhere((f) => f.key == 'mrp');
      pack.add(
        const FieldReading(
          key: 'mrp',
          status: 'found',
          value: '₹40.00',
          evidence: 'MRP ₹40.00 incl. of all taxes',
          confidence: 0.3,
          officerVerified: true,
        ),
      );
      final rs = engine.evaluate(
        pack,
        const [],
        PackContext(now: now),
        defaultRulesV1,
      );
      expect(byCode(rs, 'R7').outcome, RuleOutcome.passed);
    });

    test('M1: 500 g pack weighing 480 g is short beyond the 15 g MPE', () {
      final short = engine.evaluate(
        goodPack(),
        const [],
        PackContext(now: now, measuredNetQty: 480),
        defaultRulesV1,
      );
      expect(byCode(short, 'M1').outcome, RuleOutcome.potentialNonCompliance);
      final ok = engine.evaluate(
        goodPack(),
        const [],
        PackContext(now: now, measuredNetQty: 490),
        defaultRulesV1,
      );
      expect(byCode(ok, 'M1').outcome, RuleOutcome.passed);
    });

    test('R0: 10 g pack is out of scope and overall is notApplicable', () {
      final pack = goodPack()..removeWhere((f) => f.key == 'net_quantity');
      pack.add(found('net_quantity', '10 g'));
      final rs = engine.evaluate(
        pack,
        const [],
        PackContext(now: now),
        defaultRulesV1,
      );
      expect(RuleEngine.overall(rs), RuleOutcome.notApplicable);
    });

    test('R11: unit sale price basis is read from the label', () {
      RuleOutcome usp(String text) {
        final pack = goodPack()..removeWhere((f) => f.key == 'unit_sale_price');
        pack.add(found('unit_sale_price', text));
        return byCode(
          engine.evaluate(
            pack,
            const [],
            PackContext(now: now),
            defaultRulesV1,
          ),
          'R11',
        ).outcome;
      }

      expect(usp('₹8.00 per 100 g'), RuleOutcome.passed);
      expect(usp('₹80.00/kg'), RuleOutcome.passed);
      expect(usp('₹0.08 per g'), RuleOutcome.passed);
      expect(usp('₹9.50 per 100 g'), RuleOutcome.potentialNonCompliance);
    });

    test('G1: bad check digit asks for evidence and never fails', () {
      final pack = goodPack()..removeWhere((f) => f.key == 'gtin');
      pack.add(found('gtin', '4006381333932'));
      final rs = engine.evaluate(
        pack,
        const [],
        PackContext(now: now),
        defaultRulesV1,
      );
      expect(byCode(rs, 'G1').outcome, RuleOutcome.evidenceNeeded);
    });
  });

  group('overall precedence', () {
    RuleResult r(String code, RuleOutcome o) => RuleResult(
      code: code,
      title: '',
      legalRef: '',
      outcome: o,
      message: '',
    );
    test('PNC beats evidenceNeeded beats passed', () {
      expect(
        RuleEngine.overall([
          r('R1', RuleOutcome.passed),
          r('R2', RuleOutcome.evidenceNeeded),
        ]),
        RuleOutcome.evidenceNeeded,
      );
      expect(
        RuleEngine.overall([
          r('R2', RuleOutcome.evidenceNeeded),
          r('R8', RuleOutcome.potentialNonCompliance),
        ]),
        RuleOutcome.potentialNonCompliance,
      );
      expect(
        RuleEngine.overall([
          r('R0', RuleOutcome.notApplicable),
          r('R8', RuleOutcome.potentialNonCompliance),
        ]),
        RuleOutcome.notApplicable,
      );
    });
  });

  group('rules v2 (published live in the demo)', () {
    List<RuleSpec> v2() => [
      for (final s in defaultRulesV1)
        switch (s.code) {
          'R5' => RuleSpec(
            code: 'R5',
            title: s.title,
            legalRef: s.legalRef,
            params: const {
              'qualifiers': [
                'approx',
                'about',
                'minimum',
                'not less than',
                'when packed',
                'लगभग',
                'न्यूनतम',
                'कम से कम',
              ],
            },
          ),
          'R11' => RuleSpec(
            code: 'R11',
            title: s.title,
            legalRef: s.legalRef,
            params: const {'failOnAbsent': true},
          ),
          _ => s,
        },
    ];

    test('missing unit sale price: evidence under v1, PNC under v2', () {
      final pack = goodPack()..removeWhere((f) => f.key == 'unit_sale_price');
      pack.add(
        const FieldReading(
          key: 'unit_sale_price',
          status: 'absent',
          confidence: 0.95,
        ),
      );
      final ctx = PackContext(now: now, packFullyVisible: true);
      expect(
        byCode(
          engine.evaluate(pack, const [], ctx, defaultRulesV1),
          'R11',
        ).outcome,
        RuleOutcome.evidenceNeeded,
      );
      expect(
        byCode(engine.evaluate(pack, const [], ctx, v2()), 'R11').outcome,
        RuleOutcome.potentialNonCompliance,
      );
    });

    test('Hindi qualifier "कम से कम" is caught only under v2', () {
      final pack = goodPack()..add(found('qty_qualifier', 'कम से कम'));
      final ctx = PackContext(now: now);
      expect(
        byCode(
          engine.evaluate(pack, const [], ctx, defaultRulesV1),
          'R5',
        ).outcome,
        RuleOutcome.passed,
      );
      expect(
        byCode(engine.evaluate(pack, const [], ctx, v2()), 'R5').outcome,
        RuleOutcome.potentialNonCompliance,
      );
    });
  });

  group('context & requirement coverage', () {
    test('unknown importStatus returns needsContext and never fails', () {
      final pack = goodPack();
      final rs = engine.evaluate(
        pack,
        const [],
        PackContext(now: now, importStatus: 'unknown'),
        defaultRulesV1,
      );
      final r2 = byCode(rs, 'R2');
      expect(r2.outcome, RuleOutcome.evidenceNeeded);
      expect(r2.coverage, RuleCoverage.needsContext);
    });

    test(
      'imported pack without importer details asks for capture (notYetObserved)',
      () {
        final pack = goodPack()
          ..removeWhere((f) => f.key == 'importer_name_address');
        final rs = engine.evaluate(
          pack,
          const [],
          PackContext(now: now, importStatus: 'imported'),
          defaultRulesV1,
        );
        final r2 = byCode(rs, 'R2');
        expect(r2.outcome, RuleOutcome.evidenceNeeded);
        expect(r2.coverage, RuleCoverage.notYetObserved);
        expect(r2.retakeHint, isNotEmpty);
      },
    );

    test('imported pack with confirmed absent importer fails R2', () {
      final pack = goodPack()
        ..removeWhere((f) => f.key == 'importer_name_address')
        ..add(
          const FieldReading(
            key: 'importer_name_address',
            status: 'absent',
            confidence: 1.0,
            officerVerified: true,
          ),
        );
      final rs = engine.evaluate(
        pack,
        const [],
        PackContext(now: now, importStatus: 'imported'),
        defaultRulesV1,
      );
      final r2 = byCode(rs, 'R2');
      expect(r2.outcome, RuleOutcome.potentialNonCompliance);
      expect(r2.coverage, RuleCoverage.fail);
    });

    test('non-retail package makes declaration rules notApplicable', () {
      final rs = engine.evaluate(
        const [],
        const [],
        PackContext(now: now, ordinaryRetailPackage: false),
        defaultRulesV1,
      );
      expect(byCode(rs, 'R1').outcome, RuleOutcome.notApplicable);
      expect(byCode(rs, 'R7').outcome, RuleOutcome.notApplicable);
      expect(byCode(rs, 'R12').outcome, RuleOutcome.notApplicable);
    });
  });
}
