/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:nirikshak_client/src/protocol/protocol.dart' as _i951cdua;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'rule_def.dart' as _ikp19qr5;

/// A published, versioned set of rules. Exactly one is active.
abstract class RuleSet
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RuleSet._({
    this.id,
    required this.version,
    required this.title,
    required this.active,
    required this.publishedBy,
    required this.publishedAt,
    this.rules,
  });

  factory RuleSet({
    int? id,
    required int version,
    required String title,
    required bool active,
    required String publishedBy,
    required DateTime publishedAt,
    List<_ikp19qr5.RuleDef>? rules,
  }) = _RuleSetImpl;

  factory RuleSet.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleSet(
      id: jsonSerialization['id'] as int?,
      version: jsonSerialization['version'] as int,
      title: jsonSerialization['title'] as String,
      active: _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      publishedBy: jsonSerialization['publishedBy'] as String,
      publishedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['publishedAt'],
      ),
      rules: jsonSerialization['rules'] == null
          ? null
          : _i951cdua.Protocol().deserialize<List<_ikp19qr5.RuleDef>>(
              jsonSerialization['rules'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int version;

  String title;

  bool active;

  String publishedBy;

  DateTime publishedAt;

  List<_ikp19qr5.RuleDef>? rules;

  /// Returns a shallow copy of this [RuleSet]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RuleSet copyWith({
    int? id,
    int? version,
    String? title,
    bool? active,
    String? publishedBy,
    DateTime? publishedAt,
    List<_ikp19qr5.RuleDef>? rules =
        const _isc.$UndefinedList<_ikp19qr5.RuleDef>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleSet',
      if (id != null) 'id': id,
      'version': version,
      'title': title,
      'active': active,
      'publishedBy': publishedBy,
      'publishedAt': publishedAt.toJson(),
      if (rules != null) 'rules': rules?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleSet',
      if (id != null) 'id': id,
      'version': version,
      'title': title,
      'active': active,
      'publishedBy': publishedBy,
      'publishedAt': publishedAt.toJson(),
      if (rules != null)
        'rules': rules?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleSetImpl extends RuleSet {
  _RuleSetImpl({
    int? id,
    required int version,
    required String title,
    required bool active,
    required String publishedBy,
    required DateTime publishedAt,
    List<_ikp19qr5.RuleDef>? rules,
  }) : super._(
         id: id,
         version: version,
         title: title,
         active: active,
         publishedBy: publishedBy,
         publishedAt: publishedAt,
         rules: rules,
       );

  /// Returns a shallow copy of this [RuleSet]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RuleSet copyWith({
    Object? id = _Undefined,
    int? version,
    String? title,
    bool? active,
    String? publishedBy,
    DateTime? publishedAt,
    List<_ikp19qr5.RuleDef>? rules =
        const _isc.$UndefinedList<_ikp19qr5.RuleDef>(),
  }) {
    return RuleSet(
      id: id is int? ? id : this.id,
      version: version ?? this.version,
      title: title ?? this.title,
      active: active ?? this.active,
      publishedBy: publishedBy ?? this.publishedBy,
      publishedAt: publishedAt ?? this.publishedAt,
      rules: rules is _isc.UndefinedSentinel
          ? this.rules?.map((e0) => e0.copyWith()).toList()
          : rules,
    );
  }
}
