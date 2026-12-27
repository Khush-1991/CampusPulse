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

abstract class ClubBookmark
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ClubBookmark._({
    this.id,
    required this.clubId,
    required this.userId,
    required this.createdAt,
  });

  factory ClubBookmark({
    int? id,
    required int clubId,
    required int userId,
    required DateTime createdAt,
  }) = _ClubBookmarkImpl;

  factory ClubBookmark.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClubBookmark(
      id: jsonSerialization['id'] as int?,
      clubId: jsonSerialization['clubId'] as int,
      userId: jsonSerialization['userId'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ClubBookmarkTable();

  static const db = ClubBookmarkRepository._();

  @override
  int? id;

  int clubId;

  int userId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ClubBookmark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ClubBookmark copyWith({
    int? id,
    int? clubId,
    int? userId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClubBookmark',
      if (id != null) 'id': id,
      'clubId': clubId,
      'userId': userId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClubBookmark',
      if (id != null) 'id': id,
      'clubId': clubId,
      'userId': userId,
      'createdAt': createdAt.toJson(),
    };
  }

  static ClubBookmarkInclude include() {
    return ClubBookmarkInclude._();
  }

  static ClubBookmarkIncludeList includeList({
    _is.WhereExpressionBuilder<ClubBookmarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ClubBookmarkTable>? orderByList,
    ClubBookmarkInclude? include,
  }) {
    return ClubBookmarkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClubBookmark.t),
      orderByList: orderByList?.call(ClubBookmark.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClubBookmarkImpl extends ClubBookmark {
  _ClubBookmarkImpl({
    int? id,
    required int clubId,
    required int userId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         clubId: clubId,
         userId: userId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ClubBookmark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ClubBookmark copyWith({
    Object? id = _Undefined,
    int? clubId,
    int? userId,
    DateTime? createdAt,
  }) {
    return ClubBookmark(
      id: id is int? ? id : this.id,
      clubId: clubId ?? this.clubId,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ClubBookmarkUpdateTable extends _is.UpdateTable<ClubBookmarkTable> {
  ClubBookmarkUpdateTable(super.table);

  _is.ColumnValue<int, int> clubId(int value) => _is.ColumnValue(
    table.clubId,
    value,
  );

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ClubBookmarkTable extends _is.Table<int?> {
  ClubBookmarkTable({super.tableRelation}) : super(tableName: 'club_bookmark') {
    updateTable = ClubBookmarkUpdateTable(this);
    clubId = _is.ColumnInt(
      'clubId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ClubBookmarkUpdateTable updateTable;

  late final _is.ColumnInt clubId;

  late final _is.ColumnInt userId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    clubId,
    userId,
    createdAt,
  ];
}

class ClubBookmarkInclude extends _is.IncludeObject {
  ClubBookmarkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ClubBookmark.t;
}

class ClubBookmarkIncludeList extends _is.IncludeList {
  ClubBookmarkIncludeList._({
    _is.WhereExpressionBuilder<ClubBookmarkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ClubBookmark.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ClubBookmark.t;
}

class ClubBookmarkRepository {
  const ClubBookmarkRepository._();

  /// Returns a list of [ClubBookmark]s matching the given query parameters.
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
  Future<List<ClubBookmark>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubBookmarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ClubBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ClubBookmark>(
      where: where?.call(ClubBookmark.t),
      orderBy: orderBy?.call(ClubBookmark.t),
      orderByList: orderByList?.call(ClubBookmark.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ClubBookmark]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ClubBookmark.t`.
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
  _ida.Stream<List<ClubBookmark>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubBookmarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ClubBookmarkTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ClubBookmark>(
      where: where?.call(ClubBookmark.t),
      orderBy: orderBy?.call(ClubBookmark.t),
      orderByList: orderByList?.call(ClubBookmark.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ClubBookmark] matching the given query parameters.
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
  Future<ClubBookmark?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubBookmarkTable>? where,
    int? offset,
    _is.OrderByBuilder<ClubBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ClubBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ClubBookmark>(
      where: where?.call(ClubBookmark.t),
      orderBy: orderBy?.call(ClubBookmark.t),
      orderByList: orderByList?.call(ClubBookmark.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ClubBookmark] by its [id] or null if no such row exists.
  Future<ClubBookmark?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ClubBookmark>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ClubBookmark]s in the list and returns the inserted rows.
  ///
  /// The returned [ClubBookmark]s will have their `id` fields set.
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
  Future<List<ClubBookmark>> insert(
    _is.DatabaseSession session,
    List<ClubBookmark> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ClubBookmark>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ClubBookmark] and returns the inserted row.
  ///
  /// The returned [ClubBookmark] will have its `id` field set.
  Future<ClubBookmark> insertRow(
    _is.DatabaseSession session,
    ClubBookmark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ClubBookmark>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ClubBookmark]s in the list and returns the resulting rows.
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
  /// The returned [ClubBookmark]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClubBookmark>> upsert(
    _is.DatabaseSession session,
    List<ClubBookmark> rows, {
    required _is.ColumnSelections<ClubBookmarkTable> conflictColumns,
    _is.ColumnSelections<ClubBookmarkTable>? updateColumns,
    _is.WhereExpressionBuilder<ClubBookmarkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ClubBookmark>(
      rows,
      conflictColumns: conflictColumns(ClubBookmark.t),
      updateColumns: updateColumns?.call(ClubBookmark.t),
      updateWhere: updateWhere?.call(ClubBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ClubBookmark] and returns the resulting row.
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
  /// The returned [ClubBookmark] will have its `id` field set.
  Future<ClubBookmark?> upsertRow(
    _is.DatabaseSession session,
    ClubBookmark row, {
    required _is.ColumnSelections<ClubBookmarkTable> conflictColumns,
    _is.ColumnSelections<ClubBookmarkTable>? updateColumns,
    _is.WhereExpressionBuilder<ClubBookmarkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ClubBookmark>(
      row,
      conflictColumns: conflictColumns(ClubBookmark.t),
      updateColumns: updateColumns?.call(ClubBookmark.t),
      updateWhere: updateWhere?.call(ClubBookmark.t),
      transaction: transaction,
    );
  }

  /// Updates all [ClubBookmark]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClubBookmark>> update(
    _is.DatabaseSession session,
    List<ClubBookmark> rows, {
    _is.ColumnSelections<ClubBookmarkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ClubBookmark>(
      rows,
      columns: columns?.call(ClubBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ClubBookmark]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ClubBookmark> updateRow(
    _is.DatabaseSession session,
    ClubBookmark row, {
    _is.ColumnSelections<ClubBookmarkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ClubBookmark>(
      row,
      columns: columns?.call(ClubBookmark.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ClubBookmark] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ClubBookmark?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ClubBookmarkUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ClubBookmark>(
      id,
      columnValues: columnValues(ClubBookmark.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ClubBookmark]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClubBookmark>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ClubBookmarkUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ClubBookmarkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ClubBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ClubBookmark>(
      columnValues: columnValues(ClubBookmark.t.updateTable),
      where: where(ClubBookmark.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClubBookmark.t),
      orderByList: orderByList?.call(ClubBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ClubBookmark]s in the list and returns the deleted rows.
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
  Future<List<ClubBookmark>> delete(
    _is.DatabaseSession session,
    List<ClubBookmark> rows, {
    _is.OrderByBuilder<ClubBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ClubBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ClubBookmark>(
      rows,
      orderBy: orderBy?.call(ClubBookmark.t),
      orderByList: orderByList?.call(ClubBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ClubBookmark].
  Future<ClubBookmark> deleteRow(
    _is.DatabaseSession session,
    ClubBookmark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ClubBookmark>(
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
  Future<List<ClubBookmark>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClubBookmarkTable> where,
    _is.OrderByBuilder<ClubBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ClubBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ClubBookmark>(
      where: where(ClubBookmark.t),
      orderBy: orderBy?.call(ClubBookmark.t),
      orderByList: orderByList?.call(ClubBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubBookmarkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ClubBookmark>(
      where: where?.call(ClubBookmark.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ClubBookmark] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClubBookmarkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ClubBookmark>(
      where: where(ClubBookmark.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
