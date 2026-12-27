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

abstract class Club implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Club._({
    this.id,
    required this.name,
    required this.slug,
    required this.category,
    required this.tagline,
    required this.description,
    required this.colorHex,
    required this.iconName,
    required this.memberCount,
    required this.approvalStatus,
    required this.isFeatured,
    required this.leadEmail,
    required this.leadName,
    this.whatsappUrl,
    this.instagramHandle,
    this.discordUrl,
    this.websiteUrl,
    required this.recruitmentStatus,
    this.recruitmentDeadline,
    this.recruitmentRoles,
    this.recruitmentUrl,
    this.recruitmentNotes,
    required this.createdAt,
  });

  factory Club({
    int? id,
    required String name,
    required String slug,
    required String category,
    required String tagline,
    required String description,
    required String colorHex,
    required String iconName,
    required int memberCount,
    required String approvalStatus,
    required bool isFeatured,
    required String leadEmail,
    required String leadName,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
    required String recruitmentStatus,
    DateTime? recruitmentDeadline,
    String? recruitmentRoles,
    String? recruitmentUrl,
    String? recruitmentNotes,
    required DateTime createdAt,
  }) = _ClubImpl;

  factory Club.fromJson(Map<String, dynamic> jsonSerialization) {
    return Club(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      category: jsonSerialization['category'] as String,
      tagline: jsonSerialization['tagline'] as String,
      description: jsonSerialization['description'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      iconName: jsonSerialization['iconName'] as String,
      memberCount: jsonSerialization['memberCount'] as int,
      approvalStatus: jsonSerialization['approvalStatus'] as String,
      isFeatured: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isFeatured'],
      ),
      leadEmail: jsonSerialization['leadEmail'] as String,
      leadName: jsonSerialization['leadName'] as String,
      whatsappUrl: jsonSerialization['whatsappUrl'] as String?,
      instagramHandle: jsonSerialization['instagramHandle'] as String?,
      discordUrl: jsonSerialization['discordUrl'] as String?,
      websiteUrl: jsonSerialization['websiteUrl'] as String?,
      recruitmentStatus: jsonSerialization['recruitmentStatus'] as String,
      recruitmentDeadline: jsonSerialization['recruitmentDeadline'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['recruitmentDeadline'],
            ),
      recruitmentRoles: jsonSerialization['recruitmentRoles'] as String?,
      recruitmentUrl: jsonSerialization['recruitmentUrl'] as String?,
      recruitmentNotes: jsonSerialization['recruitmentNotes'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ClubTable();

  static const db = ClubRepository._();

  @override
  int? id;

  String name;

  String slug;

  String category;

  String tagline;

  String description;

  String colorHex;

  String iconName;

  int memberCount;

  String approvalStatus;

  bool isFeatured;

  String leadEmail;

  String leadName;

  String? whatsappUrl;

  String? instagramHandle;

  String? discordUrl;

  String? websiteUrl;

  String recruitmentStatus;

  DateTime? recruitmentDeadline;

  String? recruitmentRoles;

  String? recruitmentUrl;

  String? recruitmentNotes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Club]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Club copyWith({
    int? id,
    String? name,
    String? slug,
    String? category,
    String? tagline,
    String? description,
    String? colorHex,
    String? iconName,
    int? memberCount,
    String? approvalStatus,
    bool? isFeatured,
    String? leadEmail,
    String? leadName,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
    String? recruitmentStatus,
    DateTime? recruitmentDeadline = const _is.$UndefinedDateTime(),
    String? recruitmentRoles,
    String? recruitmentUrl,
    String? recruitmentNotes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Club',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'category': category,
      'tagline': tagline,
      'description': description,
      'colorHex': colorHex,
      'iconName': iconName,
      'memberCount': memberCount,
      'approvalStatus': approvalStatus,
      'isFeatured': isFeatured,
      'leadEmail': leadEmail,
      'leadName': leadName,
      if (whatsappUrl != null) 'whatsappUrl': whatsappUrl,
      if (instagramHandle != null) 'instagramHandle': instagramHandle,
      if (discordUrl != null) 'discordUrl': discordUrl,
      if (websiteUrl != null) 'websiteUrl': websiteUrl,
      'recruitmentStatus': recruitmentStatus,
      if (recruitmentDeadline != null)
        'recruitmentDeadline': recruitmentDeadline?.toJson(),
      if (recruitmentRoles != null) 'recruitmentRoles': recruitmentRoles,
      if (recruitmentUrl != null) 'recruitmentUrl': recruitmentUrl,
      if (recruitmentNotes != null) 'recruitmentNotes': recruitmentNotes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Club',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'category': category,
      'tagline': tagline,
      'description': description,
      'colorHex': colorHex,
      'iconName': iconName,
      'memberCount': memberCount,
      'approvalStatus': approvalStatus,
      'isFeatured': isFeatured,
      'leadEmail': leadEmail,
      'leadName': leadName,
      if (whatsappUrl != null) 'whatsappUrl': whatsappUrl,
      if (instagramHandle != null) 'instagramHandle': instagramHandle,
      if (discordUrl != null) 'discordUrl': discordUrl,
      if (websiteUrl != null) 'websiteUrl': websiteUrl,
      'recruitmentStatus': recruitmentStatus,
      if (recruitmentDeadline != null)
        'recruitmentDeadline': recruitmentDeadline?.toJson(),
      if (recruitmentRoles != null) 'recruitmentRoles': recruitmentRoles,
      if (recruitmentUrl != null) 'recruitmentUrl': recruitmentUrl,
      if (recruitmentNotes != null) 'recruitmentNotes': recruitmentNotes,
      'createdAt': createdAt.toJson(),
    };
  }

  static ClubInclude include() {
    return ClubInclude._();
  }

  static ClubIncludeList includeList({
    _is.WhereExpressionBuilder<ClubTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubTable>? orderBy,
    _is.OrderByListBuilder<ClubTable>? orderByList,
    ClubInclude? include,
  }) {
    return ClubIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Club.t),
      orderByList: orderByList?.call(Club.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClubImpl extends Club {
  _ClubImpl({
    int? id,
    required String name,
    required String slug,
    required String category,
    required String tagline,
    required String description,
    required String colorHex,
    required String iconName,
    required int memberCount,
    required String approvalStatus,
    required bool isFeatured,
    required String leadEmail,
    required String leadName,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
    required String recruitmentStatus,
    DateTime? recruitmentDeadline,
    String? recruitmentRoles,
    String? recruitmentUrl,
    String? recruitmentNotes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         category: category,
         tagline: tagline,
         description: description,
         colorHex: colorHex,
         iconName: iconName,
         memberCount: memberCount,
         approvalStatus: approvalStatus,
         isFeatured: isFeatured,
         leadEmail: leadEmail,
         leadName: leadName,
         whatsappUrl: whatsappUrl,
         instagramHandle: instagramHandle,
         discordUrl: discordUrl,
         websiteUrl: websiteUrl,
         recruitmentStatus: recruitmentStatus,
         recruitmentDeadline: recruitmentDeadline,
         recruitmentRoles: recruitmentRoles,
         recruitmentUrl: recruitmentUrl,
         recruitmentNotes: recruitmentNotes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Club]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Club copyWith({
    Object? id = _Undefined,
    String? name,
    String? slug,
    String? category,
    String? tagline,
    String? description,
    String? colorHex,
    String? iconName,
    int? memberCount,
    String? approvalStatus,
    bool? isFeatured,
    String? leadEmail,
    String? leadName,
    Object? whatsappUrl = _Undefined,
    Object? instagramHandle = _Undefined,
    Object? discordUrl = _Undefined,
    Object? websiteUrl = _Undefined,
    String? recruitmentStatus,
    DateTime? recruitmentDeadline = const _is.$UndefinedDateTime(),
    Object? recruitmentRoles = _Undefined,
    Object? recruitmentUrl = _Undefined,
    Object? recruitmentNotes = _Undefined,
    DateTime? createdAt,
  }) {
    return Club(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      category: category ?? this.category,
      tagline: tagline ?? this.tagline,
      description: description ?? this.description,
      colorHex: colorHex ?? this.colorHex,
      iconName: iconName ?? this.iconName,
      memberCount: memberCount ?? this.memberCount,
      approvalStatus: approvalStatus ?? this.approvalStatus,
      isFeatured: isFeatured ?? this.isFeatured,
      leadEmail: leadEmail ?? this.leadEmail,
      leadName: leadName ?? this.leadName,
      whatsappUrl: whatsappUrl is String? ? whatsappUrl : this.whatsappUrl,
      instagramHandle: instagramHandle is String?
          ? instagramHandle
          : this.instagramHandle,
      discordUrl: discordUrl is String? ? discordUrl : this.discordUrl,
      websiteUrl: websiteUrl is String? ? websiteUrl : this.websiteUrl,
      recruitmentStatus: recruitmentStatus ?? this.recruitmentStatus,
      recruitmentDeadline: recruitmentDeadline is _is.UndefinedSentinel
          ? this.recruitmentDeadline
          : recruitmentDeadline,
      recruitmentRoles: recruitmentRoles is String?
          ? recruitmentRoles
          : this.recruitmentRoles,
      recruitmentUrl: recruitmentUrl is String?
          ? recruitmentUrl
          : this.recruitmentUrl,
      recruitmentNotes: recruitmentNotes is String?
          ? recruitmentNotes
          : this.recruitmentNotes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ClubUpdateTable extends _is.UpdateTable<ClubTable> {
  ClubUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> tagline(String value) => _is.ColumnValue(
    table.tagline,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> colorHex(String value) => _is.ColumnValue(
    table.colorHex,
    value,
  );

  _is.ColumnValue<String, String> iconName(String value) => _is.ColumnValue(
    table.iconName,
    value,
  );

  _is.ColumnValue<int, int> memberCount(int value) => _is.ColumnValue(
    table.memberCount,
    value,
  );

  _is.ColumnValue<String, String> approvalStatus(String value) =>
      _is.ColumnValue(
        table.approvalStatus,
        value,
      );

  _is.ColumnValue<bool, bool> isFeatured(bool value) => _is.ColumnValue(
    table.isFeatured,
    value,
  );

  _is.ColumnValue<String, String> leadEmail(String value) => _is.ColumnValue(
    table.leadEmail,
    value,
  );

  _is.ColumnValue<String, String> leadName(String value) => _is.ColumnValue(
    table.leadName,
    value,
  );

  _is.ColumnValue<String, String> whatsappUrl(String? value) => _is.ColumnValue(
    table.whatsappUrl,
    value,
  );

  _is.ColumnValue<String, String> instagramHandle(String? value) =>
      _is.ColumnValue(
        table.instagramHandle,
        value,
      );

  _is.ColumnValue<String, String> discordUrl(String? value) => _is.ColumnValue(
    table.discordUrl,
    value,
  );

  _is.ColumnValue<String, String> websiteUrl(String? value) => _is.ColumnValue(
    table.websiteUrl,
    value,
  );

  _is.ColumnValue<String, String> recruitmentStatus(String value) =>
      _is.ColumnValue(
        table.recruitmentStatus,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> recruitmentDeadline(DateTime? value) =>
      _is.ColumnValue(
        table.recruitmentDeadline,
        value,
      );

  _is.ColumnValue<String, String> recruitmentRoles(String? value) =>
      _is.ColumnValue(
        table.recruitmentRoles,
        value,
      );

  _is.ColumnValue<String, String> recruitmentUrl(String? value) =>
      _is.ColumnValue(
        table.recruitmentUrl,
        value,
      );

  _is.ColumnValue<String, String> recruitmentNotes(String? value) =>
      _is.ColumnValue(
        table.recruitmentNotes,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ClubTable extends _is.Table<int?> {
  ClubTable({super.tableRelation}) : super(tableName: 'club') {
    updateTable = ClubUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    slug = _is.ColumnString(
      'slug',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    tagline = _is.ColumnString(
      'tagline',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    colorHex = _is.ColumnString(
      'colorHex',
      this,
    );
    iconName = _is.ColumnString(
      'iconName',
      this,
    );
    memberCount = _is.ColumnInt(
      'memberCount',
      this,
    );
    approvalStatus = _is.ColumnString(
      'approvalStatus',
      this,
    );
    isFeatured = _is.ColumnBool(
      'isFeatured',
      this,
    );
    leadEmail = _is.ColumnString(
      'leadEmail',
      this,
    );
    leadName = _is.ColumnString(
      'leadName',
      this,
    );
    whatsappUrl = _is.ColumnString(
      'whatsappUrl',
      this,
    );
    instagramHandle = _is.ColumnString(
      'instagramHandle',
      this,
    );
    discordUrl = _is.ColumnString(
      'discordUrl',
      this,
    );
    websiteUrl = _is.ColumnString(
      'websiteUrl',
      this,
    );
    recruitmentStatus = _is.ColumnString(
      'recruitmentStatus',
      this,
    );
    recruitmentDeadline = _is.ColumnDateTime(
      'recruitmentDeadline',
      this,
    );
    recruitmentRoles = _is.ColumnString(
      'recruitmentRoles',
      this,
    );
    recruitmentUrl = _is.ColumnString(
      'recruitmentUrl',
      this,
    );
    recruitmentNotes = _is.ColumnString(
      'recruitmentNotes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ClubUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString slug;

  late final _is.ColumnString category;

  late final _is.ColumnString tagline;

  late final _is.ColumnString description;

  late final _is.ColumnString colorHex;

  late final _is.ColumnString iconName;

  late final _is.ColumnInt memberCount;

  late final _is.ColumnString approvalStatus;

  late final _is.ColumnBool isFeatured;

  late final _is.ColumnString leadEmail;

  late final _is.ColumnString leadName;

  late final _is.ColumnString whatsappUrl;

  late final _is.ColumnString instagramHandle;

  late final _is.ColumnString discordUrl;

  late final _is.ColumnString websiteUrl;

  late final _is.ColumnString recruitmentStatus;

  late final _is.ColumnDateTime recruitmentDeadline;

  late final _is.ColumnString recruitmentRoles;

  late final _is.ColumnString recruitmentUrl;

  late final _is.ColumnString recruitmentNotes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    slug,
    category,
    tagline,
    description,
    colorHex,
    iconName,
    memberCount,
    approvalStatus,
    isFeatured,
    leadEmail,
    leadName,
    whatsappUrl,
    instagramHandle,
    discordUrl,
    websiteUrl,
    recruitmentStatus,
    recruitmentDeadline,
    recruitmentRoles,
    recruitmentUrl,
    recruitmentNotes,
    createdAt,
  ];
}

class ClubInclude extends _is.IncludeObject {
  ClubInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Club.t;
}

class ClubIncludeList extends _is.IncludeList {
  ClubIncludeList._({
    _is.WhereExpressionBuilder<ClubTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Club.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Club.t;
}

class ClubRepository {
  const ClubRepository._();

  /// Returns a list of [Club]s matching the given query parameters.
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
  Future<List<Club>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubTable>? orderBy,
    _is.OrderByListBuilder<ClubTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Club>(
      where: where?.call(Club.t),
      orderBy: orderBy?.call(Club.t),
      orderByList: orderByList?.call(Club.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Club]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Club.t`.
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
  _ida.Stream<List<Club>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubTable>? orderBy,
    _is.OrderByListBuilder<ClubTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Club>(
      where: where?.call(Club.t),
      orderBy: orderBy?.call(Club.t),
      orderByList: orderByList?.call(Club.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Club] matching the given query parameters.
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
  Future<Club?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubTable>? where,
    int? offset,
    _is.OrderByBuilder<ClubTable>? orderBy,
    _is.OrderByListBuilder<ClubTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Club>(
      where: where?.call(Club.t),
      orderBy: orderBy?.call(Club.t),
      orderByList: orderByList?.call(Club.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Club] by its [id] or null if no such row exists.
  Future<Club?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Club>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Club]s in the list and returns the inserted rows.
  ///
  /// The returned [Club]s will have their `id` fields set.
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
  Future<List<Club>> insert(
    _is.DatabaseSession session,
    List<Club> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Club>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Club] and returns the inserted row.
  ///
  /// The returned [Club] will have its `id` field set.
  Future<Club> insertRow(
    _is.DatabaseSession session,
    Club row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Club>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Club]s in the list and returns the resulting rows.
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
  /// The returned [Club]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Club>> upsert(
    _is.DatabaseSession session,
    List<Club> rows, {
    required _is.ColumnSelections<ClubTable> conflictColumns,
    _is.ColumnSelections<ClubTable>? updateColumns,
    _is.WhereExpressionBuilder<ClubTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Club>(
      rows,
      conflictColumns: conflictColumns(Club.t),
      updateColumns: updateColumns?.call(Club.t),
      updateWhere: updateWhere?.call(Club.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Club] and returns the resulting row.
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
  /// The returned [Club] will have its `id` field set.
  Future<Club?> upsertRow(
    _is.DatabaseSession session,
    Club row, {
    required _is.ColumnSelections<ClubTable> conflictColumns,
    _is.ColumnSelections<ClubTable>? updateColumns,
    _is.WhereExpressionBuilder<ClubTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Club>(
      row,
      conflictColumns: conflictColumns(Club.t),
      updateColumns: updateColumns?.call(Club.t),
      updateWhere: updateWhere?.call(Club.t),
      transaction: transaction,
    );
  }

  /// Updates all [Club]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Club>> update(
    _is.DatabaseSession session,
    List<Club> rows, {
    _is.ColumnSelections<ClubTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Club>(
      rows,
      columns: columns?.call(Club.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Club]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Club> updateRow(
    _is.DatabaseSession session,
    Club row, {
    _is.ColumnSelections<ClubTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Club>(
      row,
      columns: columns?.call(Club.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Club] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Club?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ClubUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Club>(
      id,
      columnValues: columnValues(Club.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Club]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Club>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ClubUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ClubTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClubTable>? orderBy,
    _is.OrderByListBuilder<ClubTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Club>(
      columnValues: columnValues(Club.t.updateTable),
      where: where(Club.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Club.t),
      orderByList: orderByList?.call(Club.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Club]s in the list and returns the deleted rows.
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
  Future<List<Club>> delete(
    _is.DatabaseSession session,
    List<Club> rows, {
    _is.OrderByBuilder<ClubTable>? orderBy,
    _is.OrderByListBuilder<ClubTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Club>(
      rows,
      orderBy: orderBy?.call(Club.t),
      orderByList: orderByList?.call(Club.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Club].
  Future<Club> deleteRow(
    _is.DatabaseSession session,
    Club row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Club>(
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
  Future<List<Club>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClubTable> where,
    _is.OrderByBuilder<ClubTable>? orderBy,
    _is.OrderByListBuilder<ClubTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Club>(
      where: where(Club.t),
      orderBy: orderBy?.call(Club.t),
      orderByList: orderByList?.call(Club.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClubTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Club>(
      where: where?.call(Club.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Club] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClubTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Club>(
      where: where(Club.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
