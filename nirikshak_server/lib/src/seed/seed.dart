import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../rules/rule_engine.dart';

/// Demo data for one district. Every product is a mock brand, so no real
/// company is ever shown as failing. Barcodes carry valid EAN-13 check digits.
class Seed {
  const Seed._();

  static const district = 'Pune';

  static final officers = [
    Officer(
      email: 'asha@nirikshak.demo',
      name: 'Asha Patil',
      role: OfficerRole.inspector,
      district: district,
    ),
    Officer(
      email: 'ravi@nirikshak.demo',
      name: 'Ravi Kulkarni',
      role: OfficerRole.inspector,
      district: district,
    ),
    Officer(
      email: 'meena@nirikshak.demo',
      name: 'Meena Deshpande',
      role: OfficerRole.supervisor,
      district: district,
    ),
  ];

  static final stores = [
    _store(
      'Sharma Kirana Stores',
      'Karve Road, Kothrud, Pune 411038',
      18.5074,
      73.8077,
    ),
    _store(
      'Om Sai General Stores',
      'FC Road, Shivajinagar, Pune 411005',
      18.5236,
      73.8414,
    ),
    _store(
      'Patil Supermart',
      'Aundh Road, Aundh, Pune 411007',
      18.5590,
      73.8076,
    ),
    _store(
      'Ganesh Provision Centre',
      'Laxmi Road, Sadashiv Peth, Pune 411030',
      18.5122,
      73.8521,
    ),
    _store(
      'Fresh Basket Mart',
      'Baner Road, Baner, Pune 411045',
      18.5590,
      73.7868,
    ),
    _store(
      'Joshi Traders',
      'Satara Road, Bibwewadi, Pune 411037',
      18.4799,
      73.8615,
    ),
  ];

  static final products = [
    _product('8909991000018', 'CrunchO', 'Cream biscuits', 500, 'g', 40),
    _product('8909991000025', 'ChaiDesh', 'Premium leaf tea', 250, 'g', 40),
    _product('8909991000032', 'GlowFresh', 'Coconut hair oil', 200, 'ml', 95),
    _product('8909991000049', 'Daily Dal', 'Toor dal', 500, 'g', 78),
    _product(
      '8909991000056',
      'ChocoLux',
      'Milk chocolate (imported)',
      100,
      'g',
      150,
    ),
    _product('8909991000063', 'MiniMint', 'Mouth freshener sachet', 8, 'g', 5),
  ];

  /// Explicit v1 parameters, so the dashboard shows what each rule uses.
  static const v1Params = <String, Map<String, dynamic>>{
    'R0': {'exemptAtOrBelow': 10, 'exemptAbove': 25000},
    'R5': {
      'qualifiers': [
        'approx',
        'about',
        'minimum',
        'not less than',
        'when packed',
        'लगभग',
        'न्यूनतम',
      ],
    },
    'R11': {'failOnAbsent': false},
  };

  /// Inserts each group only if its table is empty. Safe to run on every start.
  static Future<void> ifEmpty(Session session) async {
    await session.db.transaction((tx) async {
      if (await Officer.db.count(session, transaction: tx) == 0) {
        await Officer.db.insert(session, officers, transaction: tx);
      }
      if (await Store.db.count(session, transaction: tx) == 0) {
        await Store.db.insert(session, stores, transaction: tx);
      }
      if (await Product.db.count(session, transaction: tx) == 0) {
        await Product.db.insert(session, products, transaction: tx);
      }
      if (await RuleSet.db.count(session, transaction: tx) == 0) {
        final set = await RuleSet.db.insertRow(
          session,
          RuleSet(
            version: 1,
            title: 'LM (PC) Rules 2011: core declarations',
            active: true,
            publishedBy: 'seed',
            publishedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
        await RuleDef.db.insert(
          session,
          [
            for (final spec in defaultRulesV1)
              RuleDef(
                ruleSetId: set.id!,
                code: spec.code,
                title: spec.title,
                legalRef: spec.legalRef,
                paramsJson: jsonEncode(v1Params[spec.code] ?? const {}),
                enabled: spec.enabled,
              ),
          ],
          transaction: tx,
        );
      }
    });
  }

  static Store _store(String name, String address, double lat, double lng) =>
      Store(
        name: name,
        district: district,
        address: address,
        lat: lat,
        lng: lng,
      );

  static Product _product(
    String gtin,
    String brand,
    String genericName,
    double qty,
    String unit,
    double mrp,
  ) => Product(
    gtin: gtin,
    brand: brand,
    genericName: genericName,
    declaredNetQty: qty,
    unit: unit,
    referenceMrp: mrp,
    manufacturer: 'Demo Foods & Care Pvt Ltd, Pune 411019',
  );
}
