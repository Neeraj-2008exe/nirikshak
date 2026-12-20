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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// One rule inside a rule set. Thresholds and keyword lists live in paramsJson.
abstract class RuleDef
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RuleDef._({
    this.id,
    required this.ruleSetId,
    required this.code,
    required this.title,
    required this.legalRef,
    required this.paramsJson,
    required this.enabled,
  });

  factory RuleDef({
    int? id,
    required int ruleSetId,
    required String code,
    required String title,
    required String legalRef,
    required String paramsJson,
    required bool enabled,
  }) = _RuleDefImpl;

  factory RuleDef.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleDef(
      id: jsonSerialization['id'] as int?,
      ruleSetId: jsonSerialization['ruleSetId'] as int,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      legalRef: jsonSerialization['legalRef'] as String,
      paramsJson: jsonSerialization['paramsJson'] as String,
      enabled: _is.BoolJsonExtension.fromJson(jsonSerialization['enabled']),
    );
  }

  static final t = RuleDefTable();

  static const db = RuleDefRepository._();

  @override
  int? id;

  int ruleSetId;

  String code;

  String title;

  String legalRef;

  String paramsJson;

  bool enabled;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RuleDef]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RuleDef copyWith({
    int? id,
    int? ruleSetId,
    String? code,
    String? title,
    String? legalRef,
    String? paramsJson,
    bool? enabled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleDef',
      if (id != null) 'id': id,
      'ruleSetId': ruleSetId,
      'code': code,
      'title': title,
      'legalRef': legalRef,
      'paramsJson': paramsJson,
      'enabled': enabled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleDef',
      if (id != null) 'id': id,
      'ruleSetId': ruleSetId,
      'code': code,
      'title': title,
      'legalRef': legalRef,
      'paramsJson': paramsJson,
      'enabled': enabled,
    };
  }

  static RuleDefInclude include() {
    return RuleDefInclude._();
  }

  static RuleDefIncludeList includeList({
    _is.WhereExpressionBuilder<RuleDefTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleDefTable>? orderBy,
    _is.OrderByListBuilder<RuleDefTable>? orderByList,
    RuleDefInclude? include,
  }) {
    return RuleDefIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleDef.t),
      orderByList: orderByList?.call(RuleDef.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleDefImpl extends RuleDef {
  _RuleDefImpl({
    int? id,
    required int ruleSetId,
    required String code,
    required String title,
    required String legalRef,
    required String paramsJson,
    required bool enabled,
  }) : super._(
         id: id,
         ruleSetId: ruleSetId,
         code: code,
         title: title,
         legalRef: legalRef,
         paramsJson: paramsJson,
         enabled: enabled,
       );

  /// Returns a shallow copy of this [RuleDef]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RuleDef copyWith({
    Object? id = _Undefined,
    int? ruleSetId,
    String? code,
    String? title,
    String? legalRef,
    String? paramsJson,
    bool? enabled,
  }) {
    return RuleDef(
      id: id is int? ? id : this.id,
      ruleSetId: ruleSetId ?? this.ruleSetId,
      code: code ?? this.code,
      title: title ?? this.title,
      legalRef: legalRef ?? this.legalRef,
      paramsJson: paramsJson ?? this.paramsJson,
      enabled: enabled ?? this.enabled,
    );
  }
}

class RuleDefUpdateTable extends _is.UpdateTable<RuleDefTable> {
  RuleDefUpdateTable(super.table);

  _is.ColumnValue<int, int> ruleSetId(int value) => _is.ColumnValue(
    table.ruleSetId,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> legalRef(String value) => _is.ColumnValue(
    table.legalRef,
    value,
  );

  _is.ColumnValue<String, String> paramsJson(String value) => _is.ColumnValue(
    table.paramsJson,
    value,
  );

  _is.ColumnValue<bool, bool> enabled(bool value) => _is.ColumnValue(
    table.enabled,
    value,
  );
}

class RuleDefTable extends _is.Table<int?> {
  RuleDefTable({super.tableRelation}) : super(tableName: 'rule_def') {
    updateTable = RuleDefUpdateTable(this);
    ruleSetId = _is.ColumnInt(
      'ruleSetId',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    legalRef = _is.ColumnString(
      'legalRef',
      this,
    );
    paramsJson = _is.ColumnString(
      'paramsJson',
      this,
    );
    enabled = _is.ColumnBool(
      'enabled',
      this,
    );
  }

  late final RuleDefUpdateTable updateTable;

  late final _is.ColumnInt ruleSetId;

  late final _is.ColumnString code;

  late final _is.ColumnString title;

  late final _is.ColumnString legalRef;

  late final _is.ColumnString paramsJson;

  late final _is.ColumnBool enabled;

  @override
  List<_is.Column> get columns => [
    id,
    ruleSetId,
    code,
    title,
    legalRef,
    paramsJson,
    enabled,
  ];
}

class RuleDefInclude extends _is.IncludeObject {
  RuleDefInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RuleDef.t;
}

class RuleDefIncludeList extends _is.IncludeList {
  RuleDefIncludeList._({
    _is.WhereExpressionBuilder<RuleDefTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RuleDef.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RuleDef.t;
}

class RuleDefRepository {
  const RuleDefRepository._();

  /// Returns a list of [RuleDef]s matching the given query parameters.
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
  Future<List<RuleDef>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleDefTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleDefTable>? orderBy,
    _is.OrderByListBuilder<RuleDefTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RuleDef>(
      where: where?.call(RuleDef.t),
      orderBy: orderBy?.call(RuleDef.t),
      orderByList: orderByList?.call(RuleDef.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RuleDef]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RuleDef.t`.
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
  _ida.Stream<List<RuleDef>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleDefTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleDefTable>? orderBy,
    _is.OrderByListBuilder<RuleDefTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RuleDef>(
      where: where?.call(RuleDef.t),
      orderBy: orderBy?.call(RuleDef.t),
      orderByList: orderByList?.call(RuleDef.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RuleDef] matching the given query parameters.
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
  Future<RuleDef?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleDefTable>? where,
    int? offset,
    _is.OrderByBuilder<RuleDefTable>? orderBy,
    _is.OrderByListBuilder<RuleDefTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RuleDef>(
      where: where?.call(RuleDef.t),
      orderBy: orderBy?.call(RuleDef.t),
      orderByList: orderByList?.call(RuleDef.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RuleDef] by its [id] or null if no such row exists.
  Future<RuleDef?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RuleDef>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RuleDef]s in the list and returns the inserted rows.
  ///
  /// The returned [RuleDef]s will have their `id` fields set.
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
  Future<List<RuleDef>> insert(
    _is.DatabaseSession session,
    List<RuleDef> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RuleDef>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RuleDef] and returns the inserted row.
  ///
  /// The returned [RuleDef] will have its `id` field set.
  Future<RuleDef> insertRow(
    _is.DatabaseSession session,
    RuleDef row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RuleDef>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RuleDef]s in the list and returns the resulting rows.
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
  /// The returned [RuleDef]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleDef>> upsert(
    _is.DatabaseSession session,
    List<RuleDef> rows, {
    required _is.ColumnSelections<RuleDefTable> conflictColumns,
    _is.ColumnSelections<RuleDefTable>? updateColumns,
    _is.WhereExpressionBuilder<RuleDefTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RuleDef>(
      rows,
      conflictColumns: conflictColumns(RuleDef.t),
      updateColumns: updateColumns?.call(RuleDef.t),
      updateWhere: updateWhere?.call(RuleDef.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RuleDef] and returns the resulting row.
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
  /// The returned [RuleDef] will have its `id` field set.
  Future<RuleDef?> upsertRow(
    _is.DatabaseSession session,
    RuleDef row, {
    required _is.ColumnSelections<RuleDefTable> conflictColumns,
    _is.ColumnSelections<RuleDefTable>? updateColumns,
    _is.WhereExpressionBuilder<RuleDefTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RuleDef>(
      row,
      conflictColumns: conflictColumns(RuleDef.t),
      updateColumns: updateColumns?.call(RuleDef.t),
      updateWhere: updateWhere?.call(RuleDef.t),
      transaction: transaction,
    );
  }

  /// Updates all [RuleDef]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleDef>> update(
    _is.DatabaseSession session,
    List<RuleDef> rows, {
    _is.ColumnSelections<RuleDefTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RuleDef>(
      rows,
      columns: columns?.call(RuleDef.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RuleDef]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RuleDef> updateRow(
    _is.DatabaseSession session,
    RuleDef row, {
    _is.ColumnSelections<RuleDefTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RuleDef>(
      row,
      columns: columns?.call(RuleDef.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RuleDef] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RuleDef?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RuleDefUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RuleDef>(
      id,
      columnValues: columnValues(RuleDef.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RuleDef]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RuleDef>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RuleDefUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RuleDefTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RuleDefTable>? orderBy,
    _is.OrderByListBuilder<RuleDefTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RuleDef>(
      columnValues: columnValues(RuleDef.t.updateTable),
      where: where(RuleDef.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RuleDef.t),
      orderByList: orderByList?.call(RuleDef.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RuleDef]s in the list and returns the deleted rows.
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
  Future<List<RuleDef>> delete(
    _is.DatabaseSession session,
    List<RuleDef> rows, {
    _is.OrderByBuilder<RuleDefTable>? orderBy,
    _is.OrderByListBuilder<RuleDefTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RuleDef>(
      rows,
      orderBy: orderBy?.call(RuleDef.t),
      orderByList: orderByList?.call(RuleDef.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RuleDef].
  Future<RuleDef> deleteRow(
    _is.DatabaseSession session,
    RuleDef row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RuleDef>(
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
  Future<List<RuleDef>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RuleDefTable> where,
    _is.OrderByBuilder<RuleDefTable>? orderBy,
    _is.OrderByListBuilder<RuleDefTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RuleDef>(
      where: where(RuleDef.t),
      orderBy: orderBy?.call(RuleDef.t),
      orderByList: orderByList?.call(RuleDef.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RuleDefTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RuleDef>(
      where: where?.call(RuleDef.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RuleDef] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RuleDefTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RuleDef>(
      where: where(RuleDef.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
