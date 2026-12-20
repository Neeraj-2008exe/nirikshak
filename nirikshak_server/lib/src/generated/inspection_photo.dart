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
import 'photo_kind.dart' as _i64x7hb7;
import 'photo_surface.dart' as _ihcep1yn;

/// One photograph attached to an inspection.
abstract class InspectionPhoto
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  InspectionPhoto._({
    this.id,
    required this.inspectionId,
    required this.surface,
    required this.kind,
    required this.imagePath,
    this.imageUrl,
    required this.photoIndex,
    required this.createdAt,
  });

  factory InspectionPhoto({
    int? id,
    required int inspectionId,
    required _ihcep1yn.PhotoSurface surface,
    required _i64x7hb7.PhotoKind kind,
    required String imagePath,
    String? imageUrl,
    required int photoIndex,
    required DateTime createdAt,
  }) = _InspectionPhotoImpl;

  factory InspectionPhoto.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectionPhoto(
      id: jsonSerialization['id'] as int?,
      inspectionId: jsonSerialization['inspectionId'] as int,
      surface: _ihcep1yn.PhotoSurface.fromJson(
        (jsonSerialization['surface'] as String),
      ),
      kind: _i64x7hb7.PhotoKind.fromJson((jsonSerialization['kind'] as String)),
      imagePath: jsonSerialization['imagePath'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      photoIndex: jsonSerialization['photoIndex'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = InspectionPhotoTable();

  static const db = InspectionPhotoRepository._();

  @override
  int? id;

  int inspectionId;

  _ihcep1yn.PhotoSurface surface;

  _i64x7hb7.PhotoKind kind;

  String imagePath;

  String? imageUrl;

  int photoIndex;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InspectionPhoto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InspectionPhoto copyWith({
    int? id,
    int? inspectionId,
    _ihcep1yn.PhotoSurface? surface,
    _i64x7hb7.PhotoKind? kind,
    String? imagePath,
    String? imageUrl,
    int? photoIndex,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InspectionPhoto',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'surface': surface.toJson(),
      'kind': kind.toJson(),
      'imagePath': imagePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'photoIndex': photoIndex,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InspectionPhoto',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'surface': surface.toJson(),
      'kind': kind.toJson(),
      'imagePath': imagePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'photoIndex': photoIndex,
      'createdAt': createdAt.toJson(),
    };
  }

  static InspectionPhotoInclude include() {
    return InspectionPhotoInclude._();
  }

  static InspectionPhotoIncludeList includeList({
    _is.WhereExpressionBuilder<InspectionPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionPhotoTable>? orderBy,
    _is.OrderByListBuilder<InspectionPhotoTable>? orderByList,
    InspectionPhotoInclude? include,
  }) {
    return InspectionPhotoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InspectionPhoto.t),
      orderByList: orderByList?.call(InspectionPhoto.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InspectionPhotoImpl extends InspectionPhoto {
  _InspectionPhotoImpl({
    int? id,
    required int inspectionId,
    required _ihcep1yn.PhotoSurface surface,
    required _i64x7hb7.PhotoKind kind,
    required String imagePath,
    String? imageUrl,
    required int photoIndex,
    required DateTime createdAt,
  }) : super._(
         id: id,
         inspectionId: inspectionId,
         surface: surface,
         kind: kind,
         imagePath: imagePath,
         imageUrl: imageUrl,
         photoIndex: photoIndex,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InspectionPhoto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InspectionPhoto copyWith({
    Object? id = _Undefined,
    int? inspectionId,
    _ihcep1yn.PhotoSurface? surface,
    _i64x7hb7.PhotoKind? kind,
    String? imagePath,
    Object? imageUrl = _Undefined,
    int? photoIndex,
    DateTime? createdAt,
  }) {
    return InspectionPhoto(
      id: id is int? ? id : this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      surface: surface ?? this.surface,
      kind: kind ?? this.kind,
      imagePath: imagePath ?? this.imagePath,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      photoIndex: photoIndex ?? this.photoIndex,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class InspectionPhotoUpdateTable extends _is.UpdateTable<InspectionPhotoTable> {
  InspectionPhotoUpdateTable(super.table);

  _is.ColumnValue<int, int> inspectionId(int value) => _is.ColumnValue(
    table.inspectionId,
    value,
  );

  _is.ColumnValue<_ihcep1yn.PhotoSurface, _ihcep1yn.PhotoSurface> surface(
    _ihcep1yn.PhotoSurface value,
  ) => _is.ColumnValue(
    table.surface,
    value,
  );

  _is.ColumnValue<_i64x7hb7.PhotoKind, _i64x7hb7.PhotoKind> kind(
    _i64x7hb7.PhotoKind value,
  ) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> imagePath(String value) => _is.ColumnValue(
    table.imagePath,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<int, int> photoIndex(int value) => _is.ColumnValue(
    table.photoIndex,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class InspectionPhotoTable extends _is.Table<int?> {
  InspectionPhotoTable({super.tableRelation})
    : super(tableName: 'inspection_photo') {
    updateTable = InspectionPhotoUpdateTable(this);
    inspectionId = _is.ColumnInt(
      'inspectionId',
      this,
    );
    surface = _is.ColumnEnum(
      'surface',
      this,
      _is.EnumSerialization.byName,
    );
    kind = _is.ColumnEnum(
      'kind',
      this,
      _is.EnumSerialization.byName,
    );
    imagePath = _is.ColumnString(
      'imagePath',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    photoIndex = _is.ColumnInt(
      'photoIndex',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final InspectionPhotoUpdateTable updateTable;

  late final _is.ColumnInt inspectionId;

  late final _is.ColumnEnum<_ihcep1yn.PhotoSurface> surface;

  late final _is.ColumnEnum<_i64x7hb7.PhotoKind> kind;

  late final _is.ColumnString imagePath;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnInt photoIndex;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    inspectionId,
    surface,
    kind,
    imagePath,
    imageUrl,
    photoIndex,
    createdAt,
  ];
}

class InspectionPhotoInclude extends _is.IncludeObject {
  InspectionPhotoInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => InspectionPhoto.t;
}

class InspectionPhotoIncludeList extends _is.IncludeList {
  InspectionPhotoIncludeList._({
    _is.WhereExpressionBuilder<InspectionPhotoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InspectionPhoto.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InspectionPhoto.t;
}

class InspectionPhotoRepository {
  const InspectionPhotoRepository._();

  /// Returns a list of [InspectionPhoto]s matching the given query parameters.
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
  Future<List<InspectionPhoto>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionPhotoTable>? orderBy,
    _is.OrderByListBuilder<InspectionPhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InspectionPhoto>(
      where: where?.call(InspectionPhoto.t),
      orderBy: orderBy?.call(InspectionPhoto.t),
      orderByList: orderByList?.call(InspectionPhoto.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InspectionPhoto]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `InspectionPhoto.t`.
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
  _ida.Stream<List<InspectionPhoto>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionPhotoTable>? orderBy,
    _is.OrderByListBuilder<InspectionPhotoTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InspectionPhoto>(
      where: where?.call(InspectionPhoto.t),
      orderBy: orderBy?.call(InspectionPhoto.t),
      orderByList: orderByList?.call(InspectionPhoto.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InspectionPhoto] matching the given query parameters.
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
  Future<InspectionPhoto?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionPhotoTable>? where,
    int? offset,
    _is.OrderByBuilder<InspectionPhotoTable>? orderBy,
    _is.OrderByListBuilder<InspectionPhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InspectionPhoto>(
      where: where?.call(InspectionPhoto.t),
      orderBy: orderBy?.call(InspectionPhoto.t),
      orderByList: orderByList?.call(InspectionPhoto.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InspectionPhoto] by its [id] or null if no such row exists.
  Future<InspectionPhoto?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InspectionPhoto>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InspectionPhoto]s in the list and returns the inserted rows.
  ///
  /// The returned [InspectionPhoto]s will have their `id` fields set.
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
  Future<List<InspectionPhoto>> insert(
    _is.DatabaseSession session,
    List<InspectionPhoto> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InspectionPhoto>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InspectionPhoto] and returns the inserted row.
  ///
  /// The returned [InspectionPhoto] will have its `id` field set.
  Future<InspectionPhoto> insertRow(
    _is.DatabaseSession session,
    InspectionPhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InspectionPhoto>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InspectionPhoto]s in the list and returns the resulting rows.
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
  /// The returned [InspectionPhoto]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InspectionPhoto>> upsert(
    _is.DatabaseSession session,
    List<InspectionPhoto> rows, {
    required _is.ColumnSelections<InspectionPhotoTable> conflictColumns,
    _is.ColumnSelections<InspectionPhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectionPhotoTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InspectionPhoto>(
      rows,
      conflictColumns: conflictColumns(InspectionPhoto.t),
      updateColumns: updateColumns?.call(InspectionPhoto.t),
      updateWhere: updateWhere?.call(InspectionPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InspectionPhoto] and returns the resulting row.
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
  /// The returned [InspectionPhoto] will have its `id` field set.
  Future<InspectionPhoto?> upsertRow(
    _is.DatabaseSession session,
    InspectionPhoto row, {
    required _is.ColumnSelections<InspectionPhotoTable> conflictColumns,
    _is.ColumnSelections<InspectionPhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectionPhotoTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InspectionPhoto>(
      row,
      conflictColumns: conflictColumns(InspectionPhoto.t),
      updateColumns: updateColumns?.call(InspectionPhoto.t),
      updateWhere: updateWhere?.call(InspectionPhoto.t),
      transaction: transaction,
    );
  }

  /// Updates all [InspectionPhoto]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InspectionPhoto>> update(
    _is.DatabaseSession session,
    List<InspectionPhoto> rows, {
    _is.ColumnSelections<InspectionPhotoTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InspectionPhoto>(
      rows,
      columns: columns?.call(InspectionPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InspectionPhoto]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InspectionPhoto> updateRow(
    _is.DatabaseSession session,
    InspectionPhoto row, {
    _is.ColumnSelections<InspectionPhotoTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InspectionPhoto>(
      row,
      columns: columns?.call(InspectionPhoto.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InspectionPhoto] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InspectionPhoto?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InspectionPhotoUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InspectionPhoto>(
      id,
      columnValues: columnValues(InspectionPhoto.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InspectionPhoto]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InspectionPhoto>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InspectionPhotoUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InspectionPhotoTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionPhotoTable>? orderBy,
    _is.OrderByListBuilder<InspectionPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InspectionPhoto>(
      columnValues: columnValues(InspectionPhoto.t.updateTable),
      where: where(InspectionPhoto.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InspectionPhoto.t),
      orderByList: orderByList?.call(InspectionPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InspectionPhoto]s in the list and returns the deleted rows.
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
  Future<List<InspectionPhoto>> delete(
    _is.DatabaseSession session,
    List<InspectionPhoto> rows, {
    _is.OrderByBuilder<InspectionPhotoTable>? orderBy,
    _is.OrderByListBuilder<InspectionPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InspectionPhoto>(
      rows,
      orderBy: orderBy?.call(InspectionPhoto.t),
      orderByList: orderByList?.call(InspectionPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InspectionPhoto].
  Future<InspectionPhoto> deleteRow(
    _is.DatabaseSession session,
    InspectionPhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InspectionPhoto>(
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
  Future<List<InspectionPhoto>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectionPhotoTable> where,
    _is.OrderByBuilder<InspectionPhotoTable>? orderBy,
    _is.OrderByListBuilder<InspectionPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InspectionPhoto>(
      where: where(InspectionPhoto.t),
      orderBy: orderBy?.call(InspectionPhoto.t),
      orderByList: orderByList?.call(InspectionPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionPhotoTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InspectionPhoto>(
      where: where?.call(InspectionPhoto.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InspectionPhoto] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectionPhotoTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InspectionPhoto>(
      where: where(InspectionPhoto.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
