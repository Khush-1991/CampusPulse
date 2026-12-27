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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class HandoffItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isCompleted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCompleted'],
      ),
      academicYear: jsonSerialization['academicYear'] as String,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [HandoffItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
