import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../officers/officer_access.dart';

/// Rules as versioned data. A supervisor publishes a new version; every
/// inspection keeps the version it was judged under, so old verdicts never
/// change.
class RulesEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  /// The active rule set with its rules (code order).
  Future<RuleSet> active(Session session) async {
    await OfficerAccess.current(session);
    final set = await RuleSet.db.findFirstRow(
      session,
      where: (t) => t.active.equals(true),
      include: RuleSet.include(
        rules: RuleDef.includeList(orderBy: (t) => t.id),
      ),
    );
    if (set == null) throw StateError('No active rule set');
    return set;
  }

  /// Every published version, newest first, without rules.
  Future<List<RuleSet>> history(Session session) async {
    await OfficerAccess.current(session);
    return RuleSet.db.find(
      session,
      orderByList: (t) => [t.version.desc()],
      limit: 20,
    );
  }

  /// Publishes version n+1: a copy of the active rules with [paramsByCode]
  /// (rule code → JSON object) replacing those rules' parameters, and
  /// [enabledByCode] switching rules on or off. Supervisors only.
  Future<RuleSet> publish(
    Session session,
    String title,
    Map<String, String> paramsByCode,
    Map<String, bool> enabledByCode,
  ) async {
    final officer = await OfficerAccess.current(session);
    if (officer.role != OfficerRole.supervisor) {
      throw NotAnOfficerException(
        message: 'Only a supervisor can publish rules.',
      );
    }
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 120) {
      throw ArgumentError('Title must be 1 to 120 characters.');
    }
    final params = <String, String>{};
    paramsByCode.forEach((code, json) {
      final decoded = jsonDecode(json);
      if (decoded is! Map) {
        throw ArgumentError('Parameters for $code must be a JSON object.');
      }
      params[code] = jsonEncode(decoded);
    });

    return session.db.transaction((tx) async {
      final current = await RuleSet.db.findFirstRow(
        session,
        where: (t) => t.active.equals(true),
        include: RuleSet.include(rules: RuleDef.includeList()),
        transaction: tx,
      );
      if (current == null) throw StateError('No active rule set');
      final rules = current.rules ?? const <RuleDef>[];
      final known = rules.map((r) => r.code).toSet();
      final unknown = {
        ...params.keys,
        ...enabledByCode.keys,
      }.where((c) => !known.contains(c));
      if (unknown.isNotEmpty) {
        throw ArgumentError('Unknown rule codes: ${unknown.join(', ')}');
      }

      await RuleSet.db.updateRow(
        session,
        current.copyWith(active: false),
        transaction: tx,
      );
      final next = await RuleSet.db.insertRow(
        session,
        RuleSet(
          version: current.version + 1,
          title: cleanTitle,
          active: true,
          publishedBy: officer.name,
          publishedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      final copies = await RuleDef.db.insert(
        session,
        [
          for (final r in rules)
            RuleDef(
              ruleSetId: next.id!,
              code: r.code,
              title: r.title,
              legalRef: r.legalRef,
              paramsJson: params[r.code] ?? r.paramsJson,
              enabled: enabledByCode[r.code] ?? r.enabled,
            ),
        ],
        transaction: tx,
      );
      return next.copyWith(rules: copies);
    });
  }
}
