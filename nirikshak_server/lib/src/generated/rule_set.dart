/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:nirikshak_server/src/generated/protocol.dart' as _il83bztc;
import 'package:serverpod/serverpod.dart' as _is;
import 'rule_def.dart' as _ikp19qr5;

/// A published, versioned set of rules. Exactly one is active.
abstract class RuleSet
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      active: _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      publishedBy: jsonSerialization['publishedBy'] as String,
      publishedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['publishedAt'],
      ),
      rules: jsonSerialization['rules'] == null
          ? null
          : _il83bztc.Protocol().deserialize<List<_ikp19qr5.RuleDef>>(
              jsonSerialization['rules'],
            ),
    );
  }

  static final t = RuleSetTable();

  static const db = RuleSetRepository._();

  @override
  int? id;

  int version;

  String title;

  bool active;

  String publishedBy;

  DateTime publishedAt;

  List<_ikp19qr5.RuleDef>? rules;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RuleSet]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RuleSet copyWith({
    int? id,
    int? version,
    String? title,
    bool? active,
    String? publishedBy,
    DateTime? publishedAt,
    List<_ikp19qr5.RuleDef>? rules =
        const _is.$UndefinedList<_ikp19qr5.RuleDef>(),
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

  static RuleSetInclude include({_ikp19qr5.RuleDefIncludeList? rules}) {
    return RuleSetInclude._(rules: rules);
  }

  static RuleSetIncludeList includeList({
    _is.WhereExpressionBuilder<RuleSetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleSetTable>? orderBy,
    _is.OrderByListBuilder<RuleSetTable>? orderByList,
    RuleSetInclude? include,
  }) {
    return RuleSetIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleSet.t),
      orderByList: orderByList?.call(RuleSet.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  RuleSet copyWith({
    Object? id = _Undefined,
    int? version,
    String? title,
    bool? active,
    String? publishedBy,
    DateTime? publishedAt,
    List<_ikp19qr5.RuleDef>? rules =
        const _is.$UndefinedList<_ikp19qr5.RuleDef>(),
  }) {
    return RuleSet(
      id: id is int? ? id : this.id,
      version: version ?? this.version,
      title: title ?? this.title,
      active: active ?? this.active,
      publishedBy: publishedBy ?? this.publishedBy,
      publishedAt: publishedAt ?? this.publishedAt,
      rules: rules is _is.UndefinedSentinel
          ? this.rules?.map((e0) => e0.copyWith()).toList()
          : rules,
    );
  }
}

class RuleSetUpdateTable extends _is.UpdateTable<RuleSetTable> {
  RuleSetUpdateTable(super.table);

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );

  _is.ColumnValue<String, String> publishedBy(String value) => _is.ColumnValue(
    table.publishedBy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> publishedAt(DateTime value) =>
      _is.ColumnValue(
        table.publishedAt,
        value,
      );
}

class RuleSetTable extends _is.Table<int?> {
  RuleSetTable({super.tableRelation}) : super(tableName: 'rule_set') {
    updateTable = RuleSetUpdateTable(this);
    version = _is.ColumnInt(
      'version',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    active = _is.ColumnBool(
      'active',
      this,
    );
    publishedBy = _is.ColumnString(
      'publishedBy',
      this,
    );
    publishedAt = _is.ColumnDateTime(
      'publishedAt',
      this,
    );
  }

  late final RuleSetUpdateTable updateTable;

  late final _is.ColumnInt version;

  late final _is.ColumnString title;

  late final _is.ColumnBool active;

  late final _is.ColumnString publishedBy;

  late final _is.ColumnDateTime publishedAt;

  _ikp19qr5.RuleDefTable? ___rules;

  _is.ManyRelation<_ikp19qr5.RuleDefTable>? _rules;

  _ikp19qr5.RuleDefTable get __rules {
    if (___rules != null) return ___rules!;
    ___rules = _is.createRelationTable(
      relationFieldName: '__rules',
      field: RuleSet.t.id,
      foreignField: _ikp19qr5.RuleDef.t.ruleSetId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ikp19qr5.RuleDefTable(tableRelation: foreignTableRelation),
    );
    return ___rules!;
  }

  _is.ManyRelation<_ikp19qr5.RuleDefTable> get rules {
    if (_rules != null) return _rules!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'rules',
      field: RuleSet.t.id,
      foreignField: _ikp19qr5.RuleDef.t.ruleSetId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ikp19qr5.RuleDefTable(tableRelation: foreignTableRelation),
    );
    _rules = _is.ManyRelation<_ikp19qr5.RuleDefTable>(
      tableWithRelations: relationTable,
      table: _ikp19qr5.RuleDefTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _rules!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    version,
    title,
    active,
    publishedBy,
    publishedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'rules') {
      return __rules;
    }
    return null;
  }
}

class RuleSetInclude extends _is.IncludeObject {
  RuleSetInclude._({_ikp19qr5.RuleDefIncludeList? rules}) {
    _rules = rules;
  }

  _ikp19qr5.RuleDefIncludeList? _rules;

  @override
  Map<String, _is.Include?> get includes => {'rules': _rules};

  @override
  _is.Table<int?> get table => RuleSet.t;
}

class RuleSetIncludeList extends _is.IncludeList {
  RuleSetIncludeList._({
    _is.WhereExpressionBuilder<RuleSetTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RuleSet.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RuleSet.t;
}

class RuleSetRepository {
  const RuleSetRepository._();

  final attach = const RuleSetAttachRepository._();

  final attachRow = const RuleSetAttachRowRepository._();

  /// Returns a list of [RuleSet]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<RuleSet>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleSetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleSetTable>? orderBy,
    _is.OrderByListBuilder<RuleSetTable>? orderByList,
    _is.Transaction? transaction,
    RuleSetInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RuleSet>(
      where: where?.call(RuleSet.t),
      orderBy: orderBy?.call(RuleSet.t),
      orderByList: orderByList?.call(RuleSet.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RuleSet]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `RuleSet.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<RuleSet>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleSetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleSetTable>? orderBy,
    _is.OrderByListBuilder<RuleSetTable>? orderByList,
    RuleSetInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RuleSet>(
      where: where?.call(RuleSet.t),
      orderBy: orderBy?.call(RuleSet.t),
      orderByList: orderByList?.call(RuleSet.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RuleSet] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<RuleSet?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleSetTable>? where,
    int? offset,
    _is.OrderByBuilder<RuleSetTable>? orderBy,
    _is.OrderByListBuilder<RuleSetTable>? orderByList,
    _is.Transaction? transaction,
    RuleSetInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RuleSet>(
      where: where?.call(RuleSet.t),
      orderBy: orderBy?.call(RuleSet.t),
      orderByList: orderByList?.call(RuleSet.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RuleSet] by its [id] or null if no such row exists.
  Future<RuleSet?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    RuleSetInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RuleSet>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RuleSet]s in the list and returns the inserted rows.
  ///
  /// The returned [RuleSet]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleSet>> insert(
    _is.DatabaseSession session,
    List<RuleSet> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RuleSet>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RuleSet] and returns the inserted row.
  ///
  /// The returned [RuleSet] will have its `id` field set.
  Future<RuleSet> insertRow(
    _is.DatabaseSession session,
    RuleSet row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RuleSet>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RuleSet]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [RuleSet]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleSet>> upsert(
    _is.DatabaseSession session,
    List<RuleSet> rows, {
    required _is.ColumnSelections<RuleSetTable> conflictColumns,
    _is.ColumnSelections<RuleSetTable>? updateColumns,
    _is.WhereExpressionBuilder<RuleSetTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RuleSet>(
      rows,
      conflictColumns: conflictColumns(RuleSet.t),
      updateColumns: updateColumns?.call(RuleSet.t),
      updateWhere: updateWhere?.call(RuleSet.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RuleSet] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [RuleSet] will have its `id` field set.
  Future<RuleSet?> upsertRow(
    _is.DatabaseSession session,
    RuleSet row, {
    required _is.ColumnSelections<RuleSetTable> conflictColumns,
    _is.ColumnSelections<RuleSetTable>? updateColumns,
    _is.WhereExpressionBuilder<RuleSetTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RuleSet>(
      row,
      conflictColumns: conflictColumns(RuleSet.t),
      updateColumns: updateColumns?.call(RuleSet.t),
      updateWhere: updateWhere?.call(RuleSet.t),
      transaction: transaction,
    );
  }

  /// Updates all [RuleSet]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleSet>> update(
    _is.DatabaseSession session,
    List<RuleSet> rows, {
    _is.ColumnSelections<RuleSetTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RuleSet>(
      rows,
      columns: columns?.call(RuleSet.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RuleSet]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RuleSet> updateRow(
    _is.DatabaseSession session,
    RuleSet row, {
    _is.ColumnSelections<RuleSetTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RuleSet>(
      row,
      columns: columns?.call(RuleSet.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleSet] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RuleSet?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RuleSetUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RuleSet>(
      id,
      columnValues: columnValues(RuleSet.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RuleSet]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleSet>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RuleSetUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RuleSetTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleSetTable>? orderBy,
    _is.OrderByListBuilder<RuleSetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RuleSet>(
      columnValues: columnValues(RuleSet.t.updateTable),
      where: where(RuleSet.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleSet.t),
      orderByList: orderByList?.call(RuleSet.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RuleSet]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleSet>> delete(
    _is.DatabaseSession session,
    List<RuleSet> rows, {
    _is.OrderByBuilder<RuleSetTable>? orderBy,
    _is.OrderByListBuilder<RuleSetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RuleSet>(
      rows,
      orderBy: orderBy?.call(RuleSet.t),
      orderByList: orderByList?.call(RuleSet.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RuleSet].
  Future<RuleSet> deleteRow(
    _is.DatabaseSession session,
    RuleSet row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RuleSet>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleSet>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RuleSetTable> where,
    _is.OrderByBuilder<RuleSetTable>? orderBy,
    _is.OrderByListBuilder<RuleSetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RuleSet>(
      where: where(RuleSet.t),
      orderBy: orderBy?.call(RuleSet.t),
      orderByList: orderByList?.call(RuleSet.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleSetTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RuleSet>(
      where: where?.call(RuleSet.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RuleSet] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RuleSetTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RuleSet>(
      where: where(RuleSet.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RuleSetAttachRepository {
  const RuleSetAttachRepository._();

  /// Creates a relation between this [RuleSet] and the given [RuleDef]s
  /// by setting each [RuleDef]'s foreign key `ruleSetId` to refer to this [RuleSet].
  Future<void> rules(
    _is.DatabaseSession session,
    RuleSet ruleSet,
    List<_ikp19qr5.RuleDef> ruleDef, {
    _is.Transaction? transaction,
  }) async {
    if (ruleDef.any((e) => e.id == null)) {
      throw ArgumentError.notNull('ruleDef.id');
    }
    if (ruleSet.id == null) {
      throw ArgumentError.notNull('ruleSet.id');
    }

    var $ruleDef = ruleDef
        .map((e) => e.copyWith(ruleSetId: ruleSet.id))
        .toList();
    await session.db.update<_ikp19qr5.RuleDef>(
      $ruleDef,
      columns: [_ikp19qr5.RuleDef.t.ruleSetId],
      transaction: transaction,
    );
  }
}

class RuleSetAttachRowRepository {
  const RuleSetAttachRowRepository._();

  /// Creates a relation between this [RuleSet] and the given [RuleDef]
  /// by setting the [RuleDef]'s foreign key `ruleSetId` to refer to this [RuleSet].
  Future<void> rules(
    _is.DatabaseSession session,
    RuleSet ruleSet,
    _ikp19qr5.RuleDef ruleDef, {
    _is.Transaction? transaction,
  }) async {
    if (ruleDef.id == null) {
      throw ArgumentError.notNull('ruleDef.id');
    }
    if (ruleSet.id == null) {
      throw ArgumentError.notNull('ruleSet.id');
    }

    var $ruleDef = ruleDef.copyWith(ruleSetId: ruleSet.id);
    await session.db.updateRow<_ikp19qr5.RuleDef>(
      $ruleDef,
      columns: [_ikp19qr5.RuleDef.t.ruleSetId],
      transaction: transaction,
    );
  }
}
