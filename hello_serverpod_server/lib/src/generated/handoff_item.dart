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

abstract class HandoffItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HandoffItem._({
    this.id,
    required this.clubId,
    required this.itemType,
    required this.title,
    required this.content,
    this.externalUrl,
    required this.authorName,
    required this.isCompleted,
    required this.academicYear,
    required this.updatedAt,
    required this.createdAt,
  });

  factory HandoffItem({
    int? id,
    required int clubId,
    required String itemType,
    required String title,
    required String content,
    String? externalUrl,
    required String authorName,
    required bool isCompleted,
    required String academicYear,
    required DateTime updatedAt,
    required DateTime createdAt,
  }) = _HandoffItemImpl;

  factory HandoffItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return HandoffItem(
      id: jsonSerialization['id'] as int?,
      clubId: jsonSerialization['clubId'] as int,
      itemType: jsonSerialization['itemType'] as String,
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      externalUrl: jsonSerialization['externalUrl'] as String?,
      authorName: jsonSerialization['authorName'] as String,
      isCompleted: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isCompleted'],
      ),
      academicYear: jsonSerialization['academicYear'] as String,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = HandoffItemTable();

  static const db = HandoffItemRepository._();

  @override
  int? id;

  int clubId;

  String itemType;

  String title;

  String content;

  String? externalUrl;

  String authorName;

  bool isCompleted;

  String academicYear;

  DateTime updatedAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HandoffItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HandoffItem copyWith({
    int? id,
    int? clubId,
    String? itemType,
    String? title,
    String? content,
    String? externalUrl,
    String? authorName,
    bool? isCompleted,
    String? academicYear,
    DateTime? updatedAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HandoffItem',
      if (id != null) 'id': id,
      'clubId': clubId,
      'itemType': itemType,
      'title': title,
      'content': content,
      if (externalUrl != null) 'externalUrl': externalUrl,
      'authorName': authorName,
      'isCompleted': isCompleted,
      'academicYear': academicYear,
      'updatedAt': updatedAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HandoffItem',
      if (id != null) 'id': id,
      'clubId': clubId,
      'itemType': itemType,
      'title': title,
      'content': content,
      if (externalUrl != null) 'externalUrl': externalUrl,
      'authorName': authorName,
      'isCompleted': isCompleted,
      'academicYear': academicYear,
      'updatedAt': updatedAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static HandoffItemInclude include() {
    return HandoffItemInclude._();
  }

  static HandoffItemIncludeList includeList({
    _is.WhereExpressionBuilder<HandoffItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffItemTable>? orderBy,
    _is.OrderByListBuilder<HandoffItemTable>? orderByList,
    HandoffItemInclude? include,
  }) {
    return HandoffItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HandoffItem.t),
      orderByList: orderByList?.call(HandoffItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HandoffItemImpl extends HandoffItem {
  _HandoffItemImpl({
    int? id,
    required int clubId,
    required String itemType,
    required String title,
    required String content,
    String? externalUrl,
    required String authorName,
    required bool isCompleted,
    required String academicYear,
    required DateTime updatedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         clubId: clubId,
         itemType: itemType,
         title: title,
         content: content,
         externalUrl: externalUrl,
         authorName: authorName,
         isCompleted: isCompleted,
         academicYear: academicYear,
         updatedAt: updatedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HandoffItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HandoffItem copyWith({
    Object? id = _Undefined,
    int? clubId,
    String? itemType,
    String? title,
    String? content,
    Object? externalUrl = _Undefined,
    String? authorName,
    bool? isCompleted,
    String? academicYear,
    DateTime? updatedAt,
    DateTime? createdAt,
  }) {
    return HandoffItem(
      id: id is int? ? id : this.id,
      clubId: clubId ?? this.clubId,
      itemType: itemType ?? this.itemType,
      title: title ?? this.title,
      content: content ?? this.content,
      externalUrl: externalUrl is String? ? externalUrl : this.externalUrl,
      authorName: authorName ?? this.authorName,
      isCompleted: isCompleted ?? this.isCompleted,
      academicYear: academicYear ?? this.academicYear,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class HandoffItemUpdateTable extends _is.UpdateTable<HandoffItemTable> {
  HandoffItemUpdateTable(super.table);

  _is.ColumnValue<int, int> clubId(int value) => _is.ColumnValue(
    table.clubId,
    value,
  );

  _is.ColumnValue<String, String> itemType(String value) => _is.ColumnValue(
    table.itemType,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> content(String value) => _is.ColumnValue(
    table.content,
    value,
  );

  _is.ColumnValue<String, String> externalUrl(String? value) => _is.ColumnValue(
    table.externalUrl,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<bool, bool> isCompleted(bool value) => _is.ColumnValue(
    table.isCompleted,
    value,
  );

  _is.ColumnValue<String, String> academicYear(String value) => _is.ColumnValue(
    table.academicYear,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class HandoffItemTable extends _is.Table<int?> {
  HandoffItemTable({super.tableRelation}) : super(tableName: 'handoff_item') {
    updateTable = HandoffItemUpdateTable(this);
    clubId = _is.ColumnInt(
      'clubId',
      this,
    );
    itemType = _is.ColumnString(
      'itemType',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    content = _is.ColumnString(
      'content',
      this,
    );
    externalUrl = _is.ColumnString(
      'externalUrl',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    isCompleted = _is.ColumnBool(
      'isCompleted',
      this,
    );
    academicYear = _is.ColumnString(
      'academicYear',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final HandoffItemUpdateTable updateTable;

  late final _is.ColumnInt clubId;

  late final _is.ColumnString itemType;

  late final _is.ColumnString title;

  late final _is.ColumnString content;

  late final _is.ColumnString externalUrl;

  late final _is.ColumnString authorName;

  late final _is.ColumnBool isCompleted;

  late final _is.ColumnString academicYear;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    clubId,
    itemType,
    title,
    content,
    externalUrl,
    authorName,
    isCompleted,
    academicYear,
    updatedAt,
    createdAt,
  ];
}

class HandoffItemInclude extends _is.IncludeObject {
  HandoffItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HandoffItem.t;
}

class HandoffItemIncludeList extends _is.IncludeList {
  HandoffItemIncludeList._({
    _is.WhereExpressionBuilder<HandoffItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HandoffItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HandoffItem.t;
}

class HandoffItemRepository {
  const HandoffItemRepository._();

  /// Returns a list of [HandoffItem]s matching the given query parameters.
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
  Future<List<HandoffItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffItemTable>? orderBy,
    _is.OrderByListBuilder<HandoffItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HandoffItem>(
      where: where?.call(HandoffItem.t),
      orderBy: orderBy?.call(HandoffItem.t),
      orderByList: orderByList?.call(HandoffItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HandoffItem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HandoffItem.t`.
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
  _ida.Stream<List<HandoffItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffItemTable>? orderBy,
    _is.OrderByListBuilder<HandoffItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HandoffItem>(
      where: where?.call(HandoffItem.t),
      orderBy: orderBy?.call(HandoffItem.t),
      orderByList: orderByList?.call(HandoffItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HandoffItem] matching the given query parameters.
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
  Future<HandoffItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffItemTable>? where,
    int? offset,
    _is.OrderByBuilder<HandoffItemTable>? orderBy,
    _is.OrderByListBuilder<HandoffItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HandoffItem>(
      where: where?.call(HandoffItem.t),
      orderBy: orderBy?.call(HandoffItem.t),
      orderByList: orderByList?.call(HandoffItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HandoffItem] by its [id] or null if no such row exists.
  Future<HandoffItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HandoffItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HandoffItem]s in the list and returns the inserted rows.
  ///
  /// The returned [HandoffItem]s will have their `id` fields set.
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
  Future<List<HandoffItem>> insert(
    _is.DatabaseSession session,
    List<HandoffItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HandoffItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HandoffItem] and returns the inserted row.
  ///
  /// The returned [HandoffItem] will have its `id` field set.
  Future<HandoffItem> insertRow(
    _is.DatabaseSession session,
    HandoffItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HandoffItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HandoffItem]s in the list and returns the resulting rows.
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
  /// The returned [HandoffItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoffItem>> upsert(
    _is.DatabaseSession session,
    List<HandoffItem> rows, {
    required _is.ColumnSelections<HandoffItemTable> conflictColumns,
    _is.ColumnSelections<HandoffItemTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoffItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HandoffItem>(
      rows,
      conflictColumns: conflictColumns(HandoffItem.t),
      updateColumns: updateColumns?.call(HandoffItem.t),
      updateWhere: updateWhere?.call(HandoffItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HandoffItem] and returns the resulting row.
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
  /// The returned [HandoffItem] will have its `id` field set.
  Future<HandoffItem?> upsertRow(
    _is.DatabaseSession session,
    HandoffItem row, {
    required _is.ColumnSelections<HandoffItemTable> conflictColumns,
    _is.ColumnSelections<HandoffItemTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoffItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HandoffItem>(
      row,
      conflictColumns: conflictColumns(HandoffItem.t),
      updateColumns: updateColumns?.call(HandoffItem.t),
      updateWhere: updateWhere?.call(HandoffItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [HandoffItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoffItem>> update(
    _is.DatabaseSession session,
    List<HandoffItem> rows, {
    _is.ColumnSelections<HandoffItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HandoffItem>(
      rows,
      columns: columns?.call(HandoffItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HandoffItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HandoffItem> updateRow(
    _is.DatabaseSession session,
    HandoffItem row, {
    _is.ColumnSelections<HandoffItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HandoffItem>(
      row,
      columns: columns?.call(HandoffItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HandoffItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HandoffItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HandoffItemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HandoffItem>(
      id,
      columnValues: columnValues(HandoffItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HandoffItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HandoffItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HandoffItemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HandoffItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffItemTable>? orderBy,
    _is.OrderByListBuilder<HandoffItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HandoffItem>(
      columnValues: columnValues(HandoffItem.t.updateTable),
      where: where(HandoffItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HandoffItem.t),
      orderByList: orderByList?.call(HandoffItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HandoffItem]s in the list and returns the deleted rows.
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
  Future<List<HandoffItem>> delete(
    _is.DatabaseSession session,
    List<HandoffItem> rows, {
    _is.OrderByBuilder<HandoffItemTable>? orderBy,
    _is.OrderByListBuilder<HandoffItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HandoffItem>(
      rows,
      orderBy: orderBy?.call(HandoffItem.t),
      orderByList: orderByList?.call(HandoffItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HandoffItem].
  Future<HandoffItem> deleteRow(
    _is.DatabaseSession session,
    HandoffItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HandoffItem>(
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
  Future<List<HandoffItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoffItemTable> where,
    _is.OrderByBuilder<HandoffItemTable>? orderBy,
    _is.OrderByListBuilder<HandoffItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HandoffItem>(
      where: where(HandoffItem.t),
      orderBy: orderBy?.call(HandoffItem.t),
      orderByList: orderByList?.call(HandoffItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HandoffItem>(
      where: where?.call(HandoffItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HandoffItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoffItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HandoffItem>(
      where: where(HandoffItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
