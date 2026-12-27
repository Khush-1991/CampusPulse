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

abstract class EventAttendance
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  EventAttendance._({
    this.id,
    required this.eventId,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.checkedInAt,
  });

  factory EventAttendance({
    int? id,
    required int eventId,
    required int userId,
    required String userName,
    required String userEmail,
    required DateTime checkedInAt,
  }) = _EventAttendanceImpl;

  factory EventAttendance.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventAttendance(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as int,
      userId: jsonSerialization['userId'] as int,
      userName: jsonSerialization['userName'] as String,
      userEmail: jsonSerialization['userEmail'] as String,
      checkedInAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['checkedInAt'],
      ),
    );
  }

  static final t = EventAttendanceTable();

  static const db = EventAttendanceRepository._();

  @override
  int? id;

  int eventId;

  int userId;

  String userName;

  String userEmail;

  DateTime checkedInAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EventAttendance]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventAttendance copyWith({
    int? id,
    int? eventId,
    int? userId,
    String? userName,
    String? userEmail,
    DateTime? checkedInAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventAttendance',
      if (id != null) 'id': id,
      'eventId': eventId,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'checkedInAt': checkedInAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventAttendance',
      if (id != null) 'id': id,
      'eventId': eventId,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'checkedInAt': checkedInAt.toJson(),
    };
  }

  static EventAttendanceInclude include() {
    return EventAttendanceInclude._();
  }

  static EventAttendanceIncludeList includeList({
    _is.WhereExpressionBuilder<EventAttendanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventAttendanceTable>? orderBy,
    _is.OrderByListBuilder<EventAttendanceTable>? orderByList,
    EventAttendanceInclude? include,
  }) {
    return EventAttendanceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventAttendance.t),
      orderByList: orderByList?.call(EventAttendance.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventAttendanceImpl extends EventAttendance {
  _EventAttendanceImpl({
    int? id,
    required int eventId,
    required int userId,
    required String userName,
    required String userEmail,
    required DateTime checkedInAt,
  }) : super._(
         id: id,
         eventId: eventId,
         userId: userId,
         userName: userName,
         userEmail: userEmail,
         checkedInAt: checkedInAt,
       );

  /// Returns a shallow copy of this [EventAttendance]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventAttendance copyWith({
    Object? id = _Undefined,
    int? eventId,
    int? userId,
    String? userName,
    String? userEmail,
    DateTime? checkedInAt,
  }) {
    return EventAttendance(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      checkedInAt: checkedInAt ?? this.checkedInAt,
    );
  }
}

class EventAttendanceUpdateTable extends _is.UpdateTable<EventAttendanceTable> {
  EventAttendanceUpdateTable(super.table);

  _is.ColumnValue<int, int> eventId(int value) => _is.ColumnValue(
    table.eventId,
    value,
  );

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> userName(String value) => _is.ColumnValue(
    table.userName,
    value,
  );

  _is.ColumnValue<String, String> userEmail(String value) => _is.ColumnValue(
    table.userEmail,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> checkedInAt(DateTime value) =>
      _is.ColumnValue(
        table.checkedInAt,
        value,
      );
}

class EventAttendanceTable extends _is.Table<int?> {
  EventAttendanceTable({super.tableRelation})
    : super(tableName: 'event_attendance') {
    updateTable = EventAttendanceUpdateTable(this);
    eventId = _is.ColumnInt(
      'eventId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    userName = _is.ColumnString(
      'userName',
      this,
    );
    userEmail = _is.ColumnString(
      'userEmail',
      this,
    );
    checkedInAt = _is.ColumnDateTime(
      'checkedInAt',
      this,
    );
  }

  late final EventAttendanceUpdateTable updateTable;

  late final _is.ColumnInt eventId;

  late final _is.ColumnInt userId;

  late final _is.ColumnString userName;

  late final _is.ColumnString userEmail;

  late final _is.ColumnDateTime checkedInAt;

  @override
  List<_is.Column> get columns => [
    id,
    eventId,
    userId,
    userName,
    userEmail,
    checkedInAt,
  ];
}

class EventAttendanceInclude extends _is.IncludeObject {
  EventAttendanceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => EventAttendance.t;
}

class EventAttendanceIncludeList extends _is.IncludeList {
  EventAttendanceIncludeList._({
    _is.WhereExpressionBuilder<EventAttendanceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventAttendance.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EventAttendance.t;
}

class EventAttendanceRepository {
  const EventAttendanceRepository._();

  /// Returns a list of [EventAttendance]s matching the given query parameters.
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
  Future<List<EventAttendance>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventAttendanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventAttendanceTable>? orderBy,
    _is.OrderByListBuilder<EventAttendanceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventAttendance>(
      where: where?.call(EventAttendance.t),
      orderBy: orderBy?.call(EventAttendance.t),
      orderByList: orderByList?.call(EventAttendance.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EventAttendance]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EventAttendance.t`.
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
  _ida.Stream<List<EventAttendance>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventAttendanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventAttendanceTable>? orderBy,
    _is.OrderByListBuilder<EventAttendanceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EventAttendance>(
      where: where?.call(EventAttendance.t),
      orderBy: orderBy?.call(EventAttendance.t),
      orderByList: orderByList?.call(EventAttendance.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EventAttendance] matching the given query parameters.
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
  Future<EventAttendance?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventAttendanceTable>? where,
    int? offset,
    _is.OrderByBuilder<EventAttendanceTable>? orderBy,
    _is.OrderByListBuilder<EventAttendanceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventAttendance>(
      where: where?.call(EventAttendance.t),
      orderBy: orderBy?.call(EventAttendance.t),
      orderByList: orderByList?.call(EventAttendance.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventAttendance] by its [id] or null if no such row exists.
  Future<EventAttendance?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventAttendance>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventAttendance]s in the list and returns the inserted rows.
  ///
  /// The returned [EventAttendance]s will have their `id` fields set.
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
  Future<List<EventAttendance>> insert(
    _is.DatabaseSession session,
    List<EventAttendance> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventAttendance>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventAttendance] and returns the inserted row.
  ///
  /// The returned [EventAttendance] will have its `id` field set.
  Future<EventAttendance> insertRow(
    _is.DatabaseSession session,
    EventAttendance row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventAttendance>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventAttendance]s in the list and returns the resulting rows.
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
  /// The returned [EventAttendance]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventAttendance>> upsert(
    _is.DatabaseSession session,
    List<EventAttendance> rows, {
    required _is.ColumnSelections<EventAttendanceTable> conflictColumns,
    _is.ColumnSelections<EventAttendanceTable>? updateColumns,
    _is.WhereExpressionBuilder<EventAttendanceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventAttendance>(
      rows,
      conflictColumns: conflictColumns(EventAttendance.t),
      updateColumns: updateColumns?.call(EventAttendance.t),
      updateWhere: updateWhere?.call(EventAttendance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventAttendance] and returns the resulting row.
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
  /// The returned [EventAttendance] will have its `id` field set.
  Future<EventAttendance?> upsertRow(
    _is.DatabaseSession session,
    EventAttendance row, {
    required _is.ColumnSelections<EventAttendanceTable> conflictColumns,
    _is.ColumnSelections<EventAttendanceTable>? updateColumns,
    _is.WhereExpressionBuilder<EventAttendanceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventAttendance>(
      row,
      conflictColumns: conflictColumns(EventAttendance.t),
      updateColumns: updateColumns?.call(EventAttendance.t),
      updateWhere: updateWhere?.call(EventAttendance.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventAttendance]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventAttendance>> update(
    _is.DatabaseSession session,
    List<EventAttendance> rows, {
    _is.ColumnSelections<EventAttendanceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventAttendance>(
      rows,
      columns: columns?.call(EventAttendance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventAttendance]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventAttendance> updateRow(
    _is.DatabaseSession session,
    EventAttendance row, {
    _is.ColumnSelections<EventAttendanceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventAttendance>(
      row,
      columns: columns?.call(EventAttendance.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventAttendance] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventAttendance?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EventAttendanceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventAttendance>(
      id,
      columnValues: columnValues(EventAttendance.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventAttendance]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventAttendance>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventAttendanceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<EventAttendanceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventAttendanceTable>? orderBy,
    _is.OrderByListBuilder<EventAttendanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventAttendance>(
      columnValues: columnValues(EventAttendance.t.updateTable),
      where: where(EventAttendance.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventAttendance.t),
      orderByList: orderByList?.call(EventAttendance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventAttendance]s in the list and returns the deleted rows.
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
  Future<List<EventAttendance>> delete(
    _is.DatabaseSession session,
    List<EventAttendance> rows, {
    _is.OrderByBuilder<EventAttendanceTable>? orderBy,
    _is.OrderByListBuilder<EventAttendanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventAttendance>(
      rows,
      orderBy: orderBy?.call(EventAttendance.t),
      orderByList: orderByList?.call(EventAttendance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventAttendance].
  Future<EventAttendance> deleteRow(
    _is.DatabaseSession session,
    EventAttendance row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventAttendance>(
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
  Future<List<EventAttendance>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventAttendanceTable> where,
    _is.OrderByBuilder<EventAttendanceTable>? orderBy,
    _is.OrderByListBuilder<EventAttendanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventAttendance>(
      where: where(EventAttendance.t),
      orderBy: orderBy?.call(EventAttendance.t),
      orderByList: orderByList?.call(EventAttendance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventAttendanceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventAttendance>(
      where: where?.call(EventAttendance.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventAttendance] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventAttendanceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventAttendance>(
      where: where(EventAttendance.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
