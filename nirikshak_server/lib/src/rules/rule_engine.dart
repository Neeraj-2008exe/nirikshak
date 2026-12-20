// Nirikshak rule engine: pure Dart, no I/O, no generated code.
//
// The LLM only *reads* a label; this file *decides*. Every rule cites the
// Legal Metrology (Packaged Commodities) Rules, 2011. Endpoints map the
// generated Serverpod models (LabelField, StickerObs, RuleDef, Product) into
// these plain types, so the engine is unit-testable without a database.

import 'dart:convert';
import 'dart:math' as math;

enum RuleOutcome {
  passed,
  potentialNonCompliance,
  evidenceNeeded,
  notApplicable,
}

enum Band { unreadable, tentative, reliable }

/// Requirement coverage status shown for each rule on the result screen.
enum RuleCoverage {
  pass,
  fail,
  notYetObserved,
  needsContext,
}

class FieldReading {
  final String key;
  final String status; // found | absent | unreadable
  final String value;
  final double confidence;
  final String evidence;
  final String source; // printed | sticker | stamped | unknown
  final bool officerVerified;

  const FieldReading({
    required this.key,
    required this.status,
    this.value = '',
    this.confidence = 0,
    this.evidence = '',
    this.source = 'unknown',
    this.officerVerified = false,
  });

  bool get isFound => status == 'found';
  bool get isAbsent => status == 'absent';
  String get text => '$value $evidence';
}

class StickerReading {
  final String coversField;
  final String stickerMrp;
  final String underlyingMrp;
  final bool originalVisible;
  const StickerReading({
    required this.coversField,
    required this.stickerMrp,
    required this.underlyingMrp,
    required this.originalVisible,
  });
}

class ProductRef {
  final String gtin;
  final double declaredNetQty; // in g or ml (kg/L converted)
  final double referenceMrp;
  const ProductRef({
    required this.gtin,
    required this.declaredNetQty,
    required this.referenceMrp,
  });
}

class PackContext {
  final bool imageUsable;
  final bool packFullyVisible;
  final String categoryGuess;
  final double? measuredNetQty; // g or ml, tare removed
  final ProductRef? product;
  final DateTime now;
  final String? commodity;
  final String? premises;
  final String? importStatus; // domestic | imported | unknown
  final bool? ordinaryRetailPackage;
  final String? packedBeforeSale; // yes | no | unknown
  final String? manufacturerPackerSame; // yes | no | unknown
  final String? packageShape;

  const PackContext({
    this.imageUsable = true,
    this.packFullyVisible = false,
    this.categoryGuess = 'other',
    this.measuredNetQty,
    this.product,
    required this.now,
    this.commodity,
    this.premises,
    this.importStatus,
    this.ordinaryRetailPackage,
    this.packedBeforeSale,
    this.manufacturerPackerSame,
    this.packageShape,
  });
}

class RuleSpec {
  final String code;
  final String title;
  final String legalRef;
  final Map<String, dynamic> params;
  final bool enabled;
  const RuleSpec({
    required this.code,
    required this.title,
    required this.legalRef,
    this.params = const {},
    this.enabled = true,
  });

  factory RuleSpec.fromJson(
    String code,
    String title,
    String legalRef,
    String paramsJson, {
    bool enabled = true,
  }) => RuleSpec(
    code: code,
    title: title,
    legalRef: legalRef,
    params: paramsJson.isEmpty
        ? const {}
        : (jsonDecode(paramsJson) as Map<String, dynamic>),
    enabled: enabled,
  );
}

class RuleResult {
  final String code;
  final String title;
  final String legalRef;
  final RuleOutcome outcome;
  final String message;
  final String? evidenceText;
  final String? retakeHint;

  /// Advisory notApplicable results never block a Passed verdict.
  final bool advisory;

  /// Requirement coverage status for UI badges and "Capture more" flow.
  final RuleCoverage coverage;

  const RuleResult({
    required this.code,
    required this.title,
    required this.legalRef,
    required this.outcome,
    required this.message,
    this.evidenceText,
    this.retakeHint,
    this.advisory = false,
    RuleCoverage? coverage,
  }) : coverage =
           coverage ??
           (outcome == RuleOutcome.potentialNonCompliance
               ? RuleCoverage.fail
               : outcome == RuleOutcome.evidenceNeeded
               ? RuleCoverage.notYetObserved
               : RuleCoverage.pass);

  @override
  String toString() => '$code:${outcome.name}';
}

/// First Schedule, Table I bands: (upper bound inclusive, value, isPercent).
const defaultMpeTable = <List<num>>[
  [50, 9, 1],
  [100, 4.5, 0],
  [200, 4.5, 1],
  [300, 9, 0],
  [500, 3, 1],
  [1000, 15, 0],
  [10000, 1.5, 1],
  [15000, 150, 0],
  [double.infinity, 1, 1],
];

/// Maximum permissible error (g or ml) for a declared quantity. At a band
/// boundary the lower band applies (500 g → 3 % → 15 g).
double maxPermissibleError(
  double declared, [
  List<List<num>> table = defaultMpeTable,
]) {
  for (final band in table) {
    if (declared <= band[0]) {
      return band[2] == 1 ? declared * band[1] / 100 : band[1].toDouble();
    }
  }
  return declared * 0.01;
}

/// Valid EAN-13: 13 digits; weights 1,3 alternating over the first 12.
bool isValidEan13(String raw) {
  final d = raw.replaceAll(RegExp(r'\s'), '');
  if (!RegExp(r'^\d{13}$').hasMatch(d)) return false;
  var sum = 0;
  for (var i = 0; i < 12; i++) {
    sum += int.parse(d[i]) * (i.isEven ? 1 : 3);
  }
  return (10 - sum % 10) % 10 == int.parse(d[12]);
}

/// Parses "500 g", "1.5 kg", "200ml", "1 L" into grams/ml. Returns null if
/// no recognised quantity. [standardUnit] tells whether the unit symbol is SI.
({double qty, bool standardUnit, String unit})? parseQuantity(String s) {
  final m = RegExp(
    r'(\d+(?:[.,]\d+)?)\s?(kgs|kg|gms|gm|mg|g|ml|mL|ltr|lt|L|l)\b',
  ).firstMatch(s);
  if (m == null) return null;
  final n = double.parse(m.group(1)!.replaceAll(',', '.'));
  final u = m.group(2)!;
  const factor = {
    'kg': 1000.0,
    'kgs': 1000.0,
    'g': 1.0,
    'gm': 1.0,
    'gms': 1.0,
    'mg': 0.001,
    'ml': 1.0,
    'mL': 1.0,
    'L': 1000.0,
    'l': 1000.0,
    'ltr': 1000.0,
    'lt': 1000.0,
  };
  const standard = {'kg', 'g', 'mg', 'ml', 'mL', 'L', 'l'};
  return (qty: n * factor[u]!, standardUnit: standard.contains(u), unit: u);
}

/// "₹ 40.00", "Rs.40", "40" → 40.0
double? parseMoney(String s) {
  final m = RegExp(
    r'(\d+(?:,\d{3})*(?:\.\d+)?)',
  ).firstMatch(s.replaceAll(' ', ''));
  if (m == null) return null;
  return double.tryParse(m.group(1)!.replaceAll(',', ''));
}

/// YYYY-MM or MM/YYYY → first day of that month.
DateTime? parseMonth(String s) {
  var m = RegExp(r'(20\d{2})[-/.](\d{1,2})').firstMatch(s);
  if (m != null) return _month(int.parse(m.group(1)!), int.parse(m.group(2)!));
  m = RegExp(r'(\d{1,2})[-/.](20\d{2})').firstMatch(s);
  if (m != null) return _month(int.parse(m.group(2)!), int.parse(m.group(1)!));
  return null;
}

DateTime? _month(int y, int mo) =>
    (mo >= 1 && mo <= 12) ? DateTime(y, mo) : null;

class RuleEngine {
  final double reliableAt;
  final double unreadableBelow;

  const RuleEngine({this.reliableAt = 0.85, this.unreadableBelow = 0.60});

  List<RuleResult> evaluate(
    List<FieldReading> fields,
    List<StickerReading> stickers,
    PackContext ctx,
    List<RuleSpec> rules,
  ) {
    final byKey = {for (final f in fields) f.key: f};
    final e = _Eval(this, byKey, stickers, ctx);
    final out = <RuleResult>[];
    for (final r in rules.where((r) => r.enabled)) {
      final res = e.run(r);
      if (res != null) out.add(res);
    }
    return out;
  }

  static RuleOutcome overall(List<RuleResult> results) {
    if (results.any(
      (r) => r.code == 'R0' && r.outcome == RuleOutcome.notApplicable,
    )) {
      return RuleOutcome.notApplicable;
    }
    // Clear, serious violations stay red regardless of the rest of the pack:
    // price sticker over the MRP, quantity qualifier, short measured quantity.
    const hard = {'R5', 'R8', 'M1'};
    if (results.any(
      (r) =>
          hard.contains(r.code) &&
          r.outcome == RuleOutcome.potentialNonCompliance,
    )) {
      return RuleOutcome.potentialNonCompliance;
    }
    // Minor gaps (unreadable / unclear / a single failed check) give the amber
    // "partially compliant" result. Only when MORE THAN HALF of the applicable
    // checks are flagged is the pack a potential non-compliance. Checks that do
    // not apply to a product (notApplicable) are ignored.
    final applicable =
        results.where((r) => r.outcome != RuleOutcome.notApplicable).length;
    final flagged = results
        .where(
          (r) =>
              r.outcome == RuleOutcome.potentialNonCompliance ||
              r.outcome == RuleOutcome.evidenceNeeded,
        )
        .length;
    if (applicable > 0 && flagged * 2 > applicable) {
      return RuleOutcome.potentialNonCompliance;
    }
    if (flagged > 0) return RuleOutcome.evidenceNeeded;
    return RuleOutcome.passed;
  }
}

class _Eval {
  final RuleEngine eng;
  final Map<String, FieldReading> f;
  final List<StickerReading> stickers;
  final PackContext ctx;
  _Eval(this.eng, this.f, this.stickers, this.ctx);

  FieldReading get(String k) =>
      f[k] ?? FieldReading(key: k, status: 'unreadable');

  Band band(FieldReading r) {
    if (r.officerVerified) return Band.reliable;
    if (!ctx.imageUsable ||
        r.status == 'unreadable' ||
        r.confidence < eng.unreadableBelow) {
      return Band.unreadable;
    }
    if (r.confidence < eng.reliableAt) return Band.tentative;
    return Band.reliable;
  }

  bool reliableFound(FieldReading r) => r.isFound && band(r) == Band.reliable;

  /// Absent counts only if the officer confirmed it, or the model is sure AND saw the whole pack.
  bool reliableAbsent(FieldReading r) =>
      r.isAbsent &&
      (r.officerVerified ||
          (r.confidence >= eng.reliableAt &&
              ctx.packFullyVisible &&
              ctx.imageUsable));

  RuleResult res(
    RuleSpec s,
    RuleOutcome o,
    String msg, {
    String? ev,
    String? hint,
    bool advisory = false,
    RuleCoverage? coverage,
  }) => RuleResult(
    code: s.code,
    title: s.title,
    legalRef: s.legalRef,
    outcome: o,
    message: msg,
    evidenceText: ev,
    retakeHint: hint,
    advisory: advisory,
    coverage: coverage,
  );

  RuleResult pass(RuleSpec s, String msg, [String? ev]) =>
      res(s, RuleOutcome.passed, msg, ev: ev, coverage: RuleCoverage.pass);
  RuleResult fail(RuleSpec s, String msg, [String? ev]) => res(
    s,
    RuleOutcome.potentialNonCompliance,
    msg,
    ev: ev,
    coverage: RuleCoverage.fail,
  );
  RuleResult evidence(RuleSpec s, String msg, String hint, [String? ev]) => res(
    s,
    RuleOutcome.evidenceNeeded,
    msg,
    ev: ev,
    hint: hint,
    coverage: RuleCoverage.notYetObserved,
  );
  RuleResult needsContext(RuleSpec s, String msg) => res(
    s,
    RuleOutcome.evidenceNeeded,
    msg,
    coverage: RuleCoverage.needsContext,
  );

  /// Shared shape for "field must be present (and satisfy [ok])".
  RuleResult required(
    RuleSpec s,
    FieldReading r,
    String what,
    String hint, {
    bool Function(FieldReading)? ok,
    String? badMsg,
  }) {
    if (reliableFound(r)) {
      if (ok == null || ok(r)) return pass(s, '$what declared', r.evidence);
      return fail(s, badMsg ?? '$what not as required', r.evidence);
    }
    if (reliableAbsent(r)) return fail(s, '$what not declared on the pack');
    return evidence(
      s,
      'Could not reliably read $what',
      hint,
      r.evidence.isEmpty ? null : r.evidence,
    );
  }

  RuleResult? run(RuleSpec s) {
    final isRetailRule = const {
      'R1',
      'R2',
      'R3',
      'R4',
      'R5',
      'R7',
      'R8',
      'R9',
      'R11',
      'R12',
    }.contains(s.code);
    if (ctx.ordinaryRetailPackage == false && isRetailRule) {
      return res(
        s,
        RuleOutcome.notApplicable,
        'Not an ordinary retail package',
        advisory: true,
        coverage: RuleCoverage.pass,
      );
    }

    switch (s.code) {
      case 'R0':
        return r0(s);
      case 'R1':
        return required(
          s,
          get('manufacturer_name_address'),
          'Manufacturer name and address',
          'Capture the back panel with the manufacturer address',
          ok: (r) => RegExp(r'\b[1-9]\d{2}\s?\d{3}\b').hasMatch(r.text),
          badMsg: 'Manufacturer address has no PIN code',
        );
      case 'R2':
        return r2(s);
      case 'R3':
        final brand = get('brand').value.trim().toLowerCase();
        return required(
          s,
          get('generic_name'),
          'Common or generic name',
          'Photograph the front panel',
          ok: (r) => r.value.trim().toLowerCase() != brand || brand.isEmpty,
          badMsg: 'Generic name is the same as the brand name',
        );
      case 'R4':
        return required(
          s,
          get('net_quantity'),
          'Net quantity',
          'Close-up of the net quantity',
          ok: (r) => parseQuantity(r.text)?.standardUnit ?? false,
          badMsg: 'Net quantity is not in a standard unit (g, kg, ml, L)',
        );
      case 'R5':
        return r5(s);
      case 'R7':
        return required(
          s,
          get('mrp'),
          'Retail sale price (MRP)',
          'Close-up of the MRP block',
          ok: (r) => parseMoney(r.value) != null && _taxInclusive(r.text),
          badMsg: 'MRP is not marked "inclusive of all taxes"',
        );
      case 'R8':
        return r8(s);
      case 'R9':
        return r9(s);
      case 'R11':
        return r11(s);
      case 'R12':
        return r12(s);
      case 'R13':
        return res(
          s,
          RuleOutcome.notApplicable,
          'Letter height needs a physical measurement',
          advisory: true,
        );
      case 'M1':
        return m1(s);
      case 'G1':
        return g1(s);
    }
    return null;
  }

  static bool _taxInclusive(String t) {
    final n = t.toLowerCase().replaceAll(RegExp(r'[\s.]'), '');
    return n.contains('inclofalltaxes') ||
        n.contains('inclusiveofalltaxes') ||
        n.contains('inclusiveofalltax');
  }

  RuleResult r0(RuleSpec s) {
    final q = get('net_quantity');
    final parsed = parseQuantity(q.text);
    if (!reliableFound(q) || parsed == null) {
      return evidence(
        s,
        'Net quantity needed to decide whether the Rules apply',
        'Close-up of the net quantity',
      );
    }
    final min = (s.params['exemptAtOrBelow'] as num?)?.toDouble() ?? 10;
    final max = (s.params['exemptAbove'] as num?)?.toDouble() ?? 25000;
    if (parsed.qty <= min && ctx.categoryGuess != 'tobacco') {
      return res(
        s,
        RuleOutcome.notApplicable,
        'Pack of ${parsed.qty} g/ml is exempt (10 g/ml or less)',
      );
    }
    if (parsed.qty > max) {
      return res(
        s,
        RuleOutcome.notApplicable,
        'Pack above 25 kg/L is outside these Rules',
      );
    }
    return pass(
      s,
      'Within the scope of the Packaged Commodities Rules',
      q.evidence,
    );
  }

  RuleResult r2(RuleSpec s) {
    if (ctx.importStatus == 'unknown') {
      return needsContext(
        s,
        'Import status is unknown — set Domestic or Imported in Context.',
      );
    }
    final imp = get('importer_name_address');
    final origin = get('country_of_origin');
    if (ctx.importStatus == 'imported') {
      if (reliableAbsent(imp)) {
        return fail(
          s,
          'Importer name and address not declared for imported pack',
        );
      }
      if (!reliableFound(imp)) {
        return evidence(
          s,
          'Importer name and address not yet observed for imported pack',
          'Capture the back or side panel showing importer details',
        );
      }
      return required(
        s,
        origin,
        'Country of origin for an imported pack',
        'Capture the panel showing country of origin',
      );
    }
    if (imp.isFound && band(imp) != Band.reliable) {
      return evidence(
        s,
        'Importer details unclear',
        'Capture the importer panel',
      );
    }
    if (!imp.isFound) {
      return pass(s, 'No importer declared, origin not required');
    }
    return required(
      s,
      origin,
      'Country of origin for an imported pack',
      'Capture the importer panel',
    );
  }

  RuleResult r5(RuleSpec s) {
    final list =
        ((s.params['qualifiers'] as List?) ??
                const [
                  'approx',
                  'about',
                  'minimum',
                  'not less than',
                  'when packed',
                  'लगभग',
                  'न्यूनतम',
                ])
            .map((e) => e.toString().toLowerCase());
    final qual = get('qty_qualifier');
    final qty = get('net_quantity');
    for (final r in [qual, qty]) {
      if (r.isFound && band(r) == Band.reliable) {
        final t = r.text.toLowerCase();
        final hit = list.where(t.contains).toList();
        if (hit.isNotEmpty) {
          return fail(
            s,
            'Net quantity carries a qualifier ("${hit.first}")',
            r.evidence,
          );
        }
      }
    }
    if (qual.isFound && band(qual) != Band.reliable) {
      return evidence(
        s,
        'A qualifier next to the quantity is unclear',
        'Close-up of the net quantity',
      );
    }
    return pass(s, 'No qualifier on the net quantity');
  }

  RuleResult r8(RuleSpec s) {
    final onMrp = stickers.where((x) => x.coversField == 'mrp').toList();
    if (onMrp.isEmpty) return pass(s, 'No price sticker over the MRP');
    for (final st in onMrp) {
      if (!st.originalVisible) {
        return fail(
          s,
          'A sticker hides the original printed MRP',
          'Sticker: ${st.stickerMrp}',
        );
      }
      final a = parseMoney(st.stickerMrp), b = parseMoney(st.underlyingMrp);
      if (a == null || b == null) {
        return evidence(
          s,
          'Could not read both prices on the sticker and under it',
          'Close-up of the sticker edge',
        );
      }
      if (a > b) {
        return fail(
          s,
          'Higher-MRP sticker (₹${a.toStringAsFixed(2)}) over the printed ₹${b.toStringAsFixed(2)}',
          'Sticker ₹${st.stickerMrp} over printed ₹${st.underlyingMrp}',
        );
      }
    }
    return pass(s, 'Sticker lowers the price and the original stays visible');
  }

  RuleResult r9(RuleSpec s) {
    final r = get('mfg_date');
    if (reliableFound(r)) {
      final d = parseMonth(r.value) ?? parseMonth(r.evidence);
      if (d == null) {
        return evidence(
          s,
          'Manufacture date not in month/year form',
          'Close-up of the date strip',
          r.evidence,
        );
      }
      if (d.isAfter(DateTime(ctx.now.year, ctx.now.month))) {
        return fail(s, 'Manufacture date is in the future', r.evidence);
      }
      return pass(s, 'Month and year of manufacture declared', r.evidence);
    }
    if (reliableAbsent(r)) {
      return fail(s, 'Month and year of manufacture not declared');
    }
    return evidence(
      s,
      'Could not reliably read the manufacture date',
      'Close-up of the date strip',
    );
  }

  RuleResult r11(RuleSpec s) {
    if (ctx.categoryGuess == 'garment') {
      return pass(s, 'Unit sale price not required for garments');
    }
    final failOnAbsent = s.params['failOnAbsent'] == true;
    final mrpF = get('mrp'),
        qtyF = get('net_quantity'),
        up = get('unit_sale_price');
    final mrp = parseMoney(mrpF.value);
    final q = parseQuantity(qtyF.text);
    if (!reliableFound(mrpF) ||
        !reliableFound(qtyF) ||
        mrp == null ||
        q == null) {
      return evidence(
        s,
        'MRP and quantity needed to check the unit sale price',
        'Close-up of the MRP block',
      );
    }
    if (reliableAbsent(up)) {
      return failOnAbsent
          ? fail(s, 'Unit sale price not declared')
          : evidence(
              s,
              'Unit sale price not found',
              'Photograph the MRP block',
            );
    }
    if (!reliableFound(up)) {
      return evidence(
        s,
        'Could not reliably read the unit sale price',
        'Close-up of the MRP block',
      );
    }
    final printed = parseMoney(up.value);
    if (printed == null) {
      return evidence(
        s,
        'Unit sale price unreadable',
        'Close-up of the MRP block',
        up.evidence,
      );
    }
    if ((printed - mrp).abs() < 0.005) {
      return pass(s, 'MRP is the unit sale price', up.evidence);
    }
    final expected = mrp / q.qty * _unitBasis(up.text);
    final tol = math.max(0.01, expected * 0.01);
    if ((printed - expected).abs() <= tol) {
      return pass(s, 'Unit sale price matches MRP ÷ quantity', up.evidence);
    }
    return fail(
      s,
      'Unit sale price ₹${printed.toStringAsFixed(2)} ≠ expected ₹${expected.toStringAsFixed(2)}',
      up.evidence,
    );
  }

  /// Grams/ml the unit sale price refers to: "per 100 g" → 100, "/kg" → 1000,
  /// "per ml" → 1. Defaults to 1 g/ml when no basis is printed.
  static double _unitBasis(String t) {
    final m = RegExp(
      r'(?:per|/)\s*(\d+(?:\.\d+)?)?\s*(kg|g|gm|ml|l|ltr|litre|liter)\b',
      caseSensitive: false,
    ).firstMatch(t);
    if (m == null) return 1;
    final n = double.tryParse(m.group(1) ?? '') ?? 1;
    final u = m.group(2)!.toLowerCase();
    final big =
        u == 'kg' || u == 'l' || u == 'ltr' || u == 'litre' || u == 'liter';
    return n * (big ? 1000 : 1);
  }

  RuleResult r12(RuleSpec s) {
    final phone = get('consumer_care_phone'),
        email = get('consumer_care_email'),
        addr = get('consumer_care_address');
    final missing = <String>[];
    var uncertain = false;
    for (final (r, name) in [
      (phone, 'phone'),
      (email, 'email'),
      (addr, 'address'),
    ]) {
      if (reliableFound(r)) continue;
      if (reliableAbsent(r)) {
        missing.add(name);
      } else {
        uncertain = true;
      }
    }
    if (missing.isNotEmpty) {
      return fail(s, 'Consumer care ${missing.join(', ')} not declared');
    }
    if (uncertain) {
      return evidence(
        s,
        'Consumer care details unclear',
        'Photograph the consumer care panel',
      );
    }
    final phoneOk = RegExp(
      r'(\+91[\-\s]?)?[6-9]\d{9}|1800[\-\s]?\d{3}[\-\s]?\d{4}',
    ).hasMatch(phone.text.replaceAll(RegExp(r'(?<=\d)[\s-](?=\d)'), ''));
    final emailOk = RegExp(r'[\w.+-]+@[\w-]+\.[\w.]+').hasMatch(email.text);
    if (!phoneOk || !emailOk) {
      return fail(
        s,
        'Consumer care ${!phoneOk ? 'phone' : 'email'} is not valid',
        phone.evidence,
      );
    }
    return pass(s, 'Consumer care phone, email and address declared');
  }

  RuleResult m1(RuleSpec s) {
    final measured = ctx.measuredNetQty;
    if (measured == null) {
      return res(s, RuleOutcome.notApplicable, 'Not weighed', advisory: true);
    }
    final q = parseQuantity(get('net_quantity').text);
    if (q == null) {
      return evidence(
        s,
        'Declared quantity needed to compare the weight',
        'Close-up of the net quantity',
      );
    }
    final table =
        (s.params['mpeTable'] as List?)
            ?.map(
              (e) => (e as List)
                  .map((x) => x is String ? double.infinity : x as num)
                  .toList(),
            )
            .toList() ??
        defaultMpeTable;
    final mpe = maxPermissibleError(q.qty, table);
    final shortfall = q.qty - measured;
    if (shortfall > mpe) {
      return fail(
        s,
        'Short by ${shortfall.toStringAsFixed(1)} g/ml, above the ${mpe.toStringAsFixed(1)} permitted. Single pack: refer for lot sampling',
        'Declared ${q.qty.toStringAsFixed(0)}, measured ${measured.toStringAsFixed(0)}',
      );
    }
    return pass(s, 'Within the ${mpe.toStringAsFixed(1)} g/ml permitted error');
  }

  RuleResult g1(RuleSpec s) {
    final g = get('gtin');
    final digits = g.value.replaceAll(RegExp(r'\D'), '');
    if (!g.isFound || digits.isEmpty) {
      return res(
        s,
        RuleOutcome.notApplicable,
        'No barcode read',
        advisory: true,
      );
    }
    if (!isValidEan13(digits)) {
      return evidence(
        s,
        'Barcode digits failed the check digit',
        'Close-up of the digits under the barcode',
        g.evidence,
      );
    }
    final p = ctx.product;
    if (p == null) {
      return res(
        s,
        RuleOutcome.notApplicable,
        'Barcode not in the product registry',
        advisory: true,
      );
    }
    final mrp = parseMoney(get('mrp').value);
    final q = parseQuantity(get('net_quantity').text);
    final issues = <String>[];
    if (mrp != null && (mrp - p.referenceMrp).abs() > 0.005) {
      issues.add(
        'registry says ₹${p.referenceMrp.toStringAsFixed(2)}, label ₹${mrp.toStringAsFixed(2)}',
      );
    }
    if (q != null && (q.qty - p.declaredNetQty).abs() > 0.5) {
      issues.add(
        'registry says ${p.declaredNetQty.toStringAsFixed(0)}, label ${q.qty.toStringAsFixed(0)}',
      );
    }
    if (issues.isNotEmpty) {
      return evidence(
        s,
        'Registry disagrees: ${issues.join('; ')}',
        'Officer to verify against invoice',
      );
    }
    return pass(s, 'Barcode matches the registry record');
  }
}

/// The default v1 rule set, used for seeding.
const List<RuleSpec> defaultRulesV1 = [
  RuleSpec(
    code: 'R0',
    title: 'Scope',
    legalRef: 'LM(PC) Rules 2011, Rules 3, 26(a)',
  ),
  RuleSpec(
    code: 'R1',
    title: 'Manufacturer name and address',
    legalRef: 'Rule 6(1)(a)',
  ),
  RuleSpec(
    code: 'R2',
    title: 'Country of origin (imports)',
    legalRef: 'Rule 6(1)(aa)',
  ),
  RuleSpec(
    code: 'R3',
    title: 'Common or generic name',
    legalRef: 'Rule 6(1)(b)',
  ),
  RuleSpec(
    code: 'R4',
    title: 'Net quantity in standard units',
    legalRef: 'Rules 6(1)(c), 13',
  ),
  RuleSpec(
    code: 'R5',
    title: 'No qualifiers on quantity',
    legalRef: 'Rule 12(6)',
  ),
  RuleSpec(
    code: 'R7',
    title: 'MRP inclusive of all taxes',
    legalRef: 'Rule 6(1)(e)',
  ),
  RuleSpec(code: 'R8', title: 'Price sticker over MRP', legalRef: 'Rule 6(3)'),
  RuleSpec(
    code: 'R9',
    title: 'Month and year of manufacture',
    legalRef: 'Rule 6(1)(d)',
  ),
  RuleSpec(code: 'R11', title: 'Unit sale price', legalRef: 'Rule 6(11)'),
  RuleSpec(code: 'R12', title: 'Consumer care details', legalRef: 'Rule 6(2)'),
  RuleSpec(code: 'R13', title: 'Letter height', legalRef: 'Rule 7(2)–(4)'),
  RuleSpec(
    code: 'M1',
    title: 'Net quantity within permissible error',
    legalRef: 'First Schedule, Table I',
  ),
  RuleSpec(
    code: 'G1',
    title: 'Barcode registry cross-check',
    legalRef: 'Registry (future: GS1 DataKart)',
  ),
];
