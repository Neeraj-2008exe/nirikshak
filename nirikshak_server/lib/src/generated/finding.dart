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
import 'coverage_status.dart' as _ie3wog8x;
import 'outcome.dart' as _i76t1xe4;

/// The result of one rule on one inspection.
abstract class Finding
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Finding._({
    this.id,
    required this.inspectionId,
    required this.ruleCode,
    required this.title,
    required this.legalRef,
    required this.outcome,
    required this.message,
    this.evidenceText,
    this.retakeHint,
    bool? advisory,
    this.coverage,
  }) : advisory = advisory ?? false;

  factory Finding({
    int? id,
    required int inspectionId,
    required String ruleCode,
    required String title,
    required String legalRef,
    required _i76t1xe4.Outcome outcome,
    required String message,
    String? evidenceText,
    String? retakeHint,
    bool? advisory,
    _ie3wog8x.CoverageStatus? coverage,
  }) = _FindingImpl;

  factory Finding.fromJson(Map<String, dynamic> jsonSerialization) {
    return Finding(
      id: jsonSerialization['id'] as int?,
      inspectionId: jsonSerialization['inspectionId'] as int,
      ruleCode: jsonSerialization['ruleCode'] as String,
      title: jsonSerialization['title'] as String,
      legalRef: jsonSerialization['legalRef'] as String,
      outcome: _i76t1xe4.Outcome.fromJson(
        (jsonSerialization['outcome'] as String),
      ),
      message: jsonSerialization['message'] as String,
      evidenceText: jsonSerialization['evidenceText'] as String?,
      retakeHint: jsonSerialization['retakeHint'] as String?,
      advisory: jsonSerialization['advisory'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['advisory']),
      coverage: jsonSerialization['coverage'] == null
          ? null
          : _ie3wog8x.CoverageStatus.fromJson(
              (jsonSerialization['coverage'] as String),
            ),
    );
  }

  static final t = FindingTable();

  static const db = FindingRepository._();

  @override
  int? id;

  int inspectionId;

  String ruleCode;

  String title;

  String legalRef;

  _i76t1xe4.Outcome outcome;

  String message;

  String? evidenceText;

  String? retakeHint;

  bool advisory;

  _ie3wog8x.CoverageStatus? coverage;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Finding]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Finding copyWith({
    int? id,
    int? inspectionId,
    String? ruleCode,
    String? title,
    String? legalRef,
    _i76t1xe4.Outcome? outcome,
    String? message,
    String? evidenceText,
    String? retakeHint,
    bool? advisory,
    _ie3wog8x.CoverageStatus? coverage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Finding',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'ruleCode': ruleCode,
      'title': title,
      'legalRef': legalRef,
      'outcome': outcome.toJson(),
      'message': message,
      if (evidenceText != null) 'evidenceText': evidenceText,
      if (retakeHint != null) 'retakeHint': retakeHint,
      'advisory': advisory,
      if (coverage != null) 'coverage': coverage?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Finding',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'ruleCode': ruleCode,
      'title': title,
      'legalRef': legalRef,
      'outcome': outcome.toJson(),
      'message': message,
      if (evidenceText != null) 'evidenceText': evidenceText,
      if (retakeHint != null) 'retakeHint': retakeHint,
      'advisory': advisory,
      if (coverage != null) 'coverage': coverage?.toJson(),
    };
  }

  static FindingInclude include() {
    return FindingInclude._();
  }

  static FindingIncludeList includeList({
    _is.WhereExpressionBuilder<FindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FindingTable>? orderBy,
    _is.OrderByListBuilder<FindingTable>? orderByList,
    FindingInclude? include,
  }) {
    return FindingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Finding.t),
      orderByList: orderByList?.call(Finding.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FindingImpl extends Finding {
  _FindingImpl({
    int? id,
    required int inspectionId,
    required String ruleCode,
    required String title,
    required String legalRef,
    required _i76t1xe4.Outcome outcome,
    required String message,
    String? evidenceText,
    String? retakeHint,
    bool? advisory,
    _ie3wog8x.CoverageStatus? coverage,
  }) : super._(
         id: id,
         inspectionId: inspectionId,
         ruleCode: ruleCode,
         title: title,
         legalRef: legalRef,
         outcome: outcome,
         message: message,
         evidenceText: evidenceText,
         retakeHint: retakeHint,
         advisory: advisory,
         coverage: coverage,
       );

  /// Returns a shallow copy of this [Finding]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Finding copyWith({
    Object? id = _Undefined,
    int? inspectionId,
    String? ruleCode,
    String? title,
    String? legalRef,
    _i76t1xe4.Outcome? outcome,
    String? message,
    Object? evidenceText = _Undefined,
    Object? retakeHint = _Undefined,
    bool? advisory,
    Object? coverage = _Undefined,
  }) {
    return Finding(
      id: id is int? ? id : this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      ruleCode: ruleCode ?? this.ruleCode,
      title: title ?? this.title,
      legalRef: legalRef ?? this.legalRef,
      outcome: outcome ?? this.outcome,
      message: message ?? this.message,
      evidenceText: evidenceText is String? ? evidenceText : this.evidenceText,
      retakeHint: retakeHint is String? ? retakeHint : this.retakeHint,
      advisory: advisory ?? this.advisory,
      coverage: coverage is _ie3wog8x.CoverageStatus?
          ? coverage
          : this.coverage,
    );
  }
}

class FindingUpdateTable extends _is.UpdateTable<FindingTable> {
  FindingUpdateTable(super.table);

  _is.ColumnValue<int, int> inspectionId(int value) => _is.ColumnValue(
    table.inspectionId,
    value,
  );

  _is.ColumnValue<String, String> ruleCode(String value) => _is.ColumnValue(
    table.ruleCode,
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

  _is.ColumnValue<_i76t1xe4.Outcome, _i76t1xe4.Outcome> outcome(
    _i76t1xe4.Outcome value,
  ) => _is.ColumnValue(
    table.outcome,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<String, String> evidenceText(String? value) =>
      _is.ColumnValue(
        table.evidenceText,
        value,
      );

  _is.ColumnValue<String, String> retakeHint(String? value) => _is.ColumnValue(
    table.retakeHint,
    value,
  );

  _is.ColumnValue<bool, bool> advisory(bool value) => _is.ColumnValue(
    table.advisory,
    value,
  );

  _is.ColumnValue<_ie3wog8x.CoverageStatus, _ie3wog8x.CoverageStatus> coverage(
    _ie3wog8x.CoverageStatus? value,
  ) => _is.ColumnValue(
    table.coverage,
    value,
  );
}

class FindingTable extends _is.Table<int?> {
  FindingTable({super.tableRelation}) : super(tableName: 'finding') {
    updateTable = FindingUpdateTable(this);
    inspectionId = _is.ColumnInt(
      'inspectionId',
      this,
    );
    ruleCode = _is.ColumnString(
      'ruleCode',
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
    outcome = _is.ColumnEnum(
      'outcome',
      this,
      _is.EnumSerialization.byName,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    evidenceText = _is.ColumnString(
      'evidenceText',
      this,
    );
    retakeHint = _is.ColumnString(
      'retakeHint',
      this,
    );
    advisory = _is.ColumnBool(
      'advisory',
      this,
      hasDefault: true,
    );
    coverage = _is.ColumnEnum(
      'coverage',
      this,
      _is.EnumSerialization.byName,
    );
  }

  late final FindingUpdateTable updateTable;

  late final _is.ColumnInt inspectionId;

  late final _is.ColumnString ruleCode;

  late final _is.ColumnString title;

  late final _is.ColumnString legalRef;

  late final _is.ColumnEnum<_i76t1xe4.Outcome> outcome;

  late final _is.ColumnString message;

  late final _is.ColumnString evidenceText;

  late final _is.ColumnString retakeHint;

  late final _is.ColumnBool advisory;

  late final _is.ColumnEnum<_ie3wog8x.CoverageStatus> coverage;

  @override
  List<_is.Column> get columns => [
    id,
    inspectionId,
    ruleCode,
    title,
    legalRef,
    outcome,
    message,
    evidenceText,
    retakeHint,
    advisory,
    coverage,
  ];
}

class FindingInclude extends _is.IncludeObject {
  FindingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Finding.t;
}

class FindingIncludeList extends _is.IncludeList {
  FindingIncludeList._({
    _is.WhereExpressionBuilder<FindingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Finding.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Finding.t;
}

class FindingRepository {
  const FindingRepository._();

  /// Returns a list of [Finding]s matching the given query parameters.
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
  Future<List<Finding>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FindingTable>? orderBy,
    _is.OrderByListBuilder<FindingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Finding>(
      where: where?.call(Finding.t),
      orderBy: orderBy?.call(Finding.t),
      orderByList: orderByList?.call(Finding.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Finding]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Finding.t`.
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
  _ida.Stream<List<Finding>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FindingTable>? orderBy,
    _is.OrderByListBuilder<FindingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Finding>(
      where: where?.call(Finding.t),
      orderBy: orderBy?.call(Finding.t),
      orderByList: orderByList?.call(Finding.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Finding] matching the given query parameters.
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
  Future<Finding?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FindingTable>? where,
    int? offset,
    _is.OrderByBuilder<FindingTable>? orderBy,
    _is.OrderByListBuilder<FindingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Finding>(
      where: where?.call(Finding.t),
      orderBy: orderBy?.call(Finding.t),
      orderByList: orderByList?.call(Finding.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Finding] by its [id] or null if no such row exists.
  Future<Finding?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Finding>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Finding]s in the list and returns the inserted rows.
  ///
  /// The returned [Finding]s will have their `id` fields set.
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
  Future<List<Finding>> insert(
    _is.DatabaseSession session,
    List<Finding> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Finding>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Finding] and returns the inserted row.
  ///
  /// The returned [Finding] will have its `id` field set.
  Future<Finding> insertRow(
    _is.DatabaseSession session,
    Finding row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Finding>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Finding]s in the list and returns the resulting rows.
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
  /// The returned [Finding]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Finding>> upsert(
    _is.DatabaseSession session,
    List<Finding> rows, {
    required _is.ColumnSelections<FindingTable> conflictColumns,
    _is.ColumnSelections<FindingTable>? updateColumns,
    _is.WhereExpressionBuilder<FindingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Finding>(
      rows,
      conflictColumns: conflictColumns(Finding.t),
      updateColumns: updateColumns?.call(Finding.t),
      updateWhere: updateWhere?.call(Finding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Finding] and returns the resulting row.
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
  /// The returned [Finding] will have its `id` field set.
  Future<Finding?> upsertRow(
    _is.DatabaseSession session,
    Finding row, {
    required _is.ColumnSelections<FindingTable> conflictColumns,
    _is.ColumnSelections<FindingTable>? updateColumns,
    _is.WhereExpressionBuilder<FindingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Finding>(
      row,
      conflictColumns: conflictColumns(Finding.t),
      updateColumns: updateColumns?.call(Finding.t),
      updateWhere: updateWhere?.call(Finding.t),
      transaction: transaction,
    );
  }

  /// Updates all [Finding]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Finding>> update(
    _is.DatabaseSession session,
    List<Finding> rows, {
    _is.ColumnSelections<FindingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Finding>(
      rows,
      columns: columns?.call(Finding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Finding]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Finding> updateRow(
    _is.DatabaseSession session,
    Finding row, {
    _is.ColumnSelections<FindingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Finding>(
      row,
      columns: columns?.call(Finding.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Finding] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Finding?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FindingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Finding>(
      id,
      columnValues: columnValues(Finding.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Finding]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Finding>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FindingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FindingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FindingTable>? orderBy,
    _is.OrderByListBuilder<FindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Finding>(
      columnValues: columnValues(Finding.t.updateTable),
      where: where(Finding.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Finding.t),
      orderByList: orderByList?.call(Finding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Finding]s in the list and returns the deleted rows.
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
  Future<List<Finding>> delete(
    _is.DatabaseSession session,
    List<Finding> rows, {
    _is.OrderByBuilder<FindingTable>? orderBy,
    _is.OrderByListBuilder<FindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Finding>(
      rows,
      orderBy: orderBy?.call(Finding.t),
      orderByList: orderByList?.call(Finding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Finding].
  Future<Finding> deleteRow(
    _is.DatabaseSession session,
    Finding row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Finding>(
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
  Future<List<Finding>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FindingTable> where,
    _is.OrderByBuilder<FindingTable>? orderBy,
    _is.OrderByListBuilder<FindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Finding>(
      where: where(Finding.t),
      orderBy: orderBy?.call(Finding.t),
      orderByList: orderByList?.call(Finding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FindingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Finding>(
      where: where?.call(Finding.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Finding] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FindingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Finding>(
      where: where(Finding.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
