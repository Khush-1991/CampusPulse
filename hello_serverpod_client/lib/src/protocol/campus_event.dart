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

abstract class CampusEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusEvent._({
    this.id,
    required this.clubId,
    required this.clubName,
    required this.title,
    required this.description,
    required this.category,
    required this.venue,
    required this.startTime,
    required this.endTime,
    required this.capacity,
    required this.rsvpCount,
    required this.checkInCount,
    required this.checkInCode,
    required this.accentHex,
    this.registrationUrl,
    required this.createdByUserId,
    required this.isFeatured,
    required this.createdAt,
  });

  factory CampusEvent({
    int? id,
    required int clubId,
    required String clubName,
    required String title,
    required String description,
    required String category,
    required String venue,
    required DateTime startTime,
    required DateTime endTime,
    required int capacity,
    required int rsvpCount,
    required int checkInCount,
    required String checkInCode,
    required String accentHex,
    String? registrationUrl,
    required int createdByUserId,
    required bool isFeatured,
    required DateTime createdAt,
  }) = _CampusEventImpl;

  factory CampusEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusEvent(
      id: jsonSerialization['id'] as int?,
      clubId: jsonSerialization['clubId'] as int,
      clubName: jsonSerialization['clubName'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      venue: jsonSerialization['venue'] as String,
      startTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startTime'],
      ),
      endTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['endTime'],
      ),
      capacity: jsonSerialization['capacity'] as int,
      rsvpCount: jsonSerialization['rsvpCount'] as int,
      checkInCount: jsonSerialization['checkInCount'] as int,
      checkInCode: jsonSerialization['checkInCode'] as String,
      accentHex: jsonSerialization['accentHex'] as String,
      registrationUrl: jsonSerialization['registrationUrl'] as String?,
      createdByUserId: jsonSerialization['createdByUserId'] as int,
      isFeatured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isFeatured'],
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

  String clubName;

  String title;

  String description;

  String category;

  String venue;

  DateTime startTime;

  DateTime endTime;

  int capacity;

  int rsvpCount;

  int checkInCount;

  String checkInCode;

  String accentHex;

  String? registrationUrl;

  int createdByUserId;

  bool isFeatured;

  DateTime createdAt;

  /// Returns a shallow copy of this [CampusEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusEvent copyWith({
    int? id,
    int? clubId,
    String? clubName,
    String? title,
    String? description,
    String? category,
    String? venue,
    DateTime? startTime,
    DateTime? endTime,
    int? capacity,
    int? rsvpCount,
    int? checkInCount,
    String? checkInCode,
    String? accentHex,
    String? registrationUrl,
    int? createdByUserId,
    bool? isFeatured,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusEvent',
      if (id != null) 'id': id,
      'clubId': clubId,
      'clubName': clubName,
      'title': title,
      'description': description,
      'category': category,
      'venue': venue,
      'startTime': startTime.toJson(),
      'endTime': endTime.toJson(),
      'capacity': capacity,
      'rsvpCount': rsvpCount,
      'checkInCount': checkInCount,
      'checkInCode': checkInCode,
      'accentHex': accentHex,
      if (registrationUrl != null) 'registrationUrl': registrationUrl,
      'createdByUserId': createdByUserId,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusEvent',
      if (id != null) 'id': id,
      'clubId': clubId,
      'clubName': clubName,
      'title': title,
      'description': description,
      'category': category,
      'venue': venue,
      'startTime': startTime.toJson(),
      'endTime': endTime.toJson(),
      'capacity': capacity,
      'rsvpCount': rsvpCount,
      'checkInCount': checkInCount,
      'checkInCode': checkInCode,
      'accentHex': accentHex,
      if (registrationUrl != null) 'registrationUrl': registrationUrl,
      'createdByUserId': createdByUserId,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusEventImpl extends CampusEvent {
  _CampusEventImpl({
    int? id,
    required int clubId,
    required String clubName,
    required String title,
    required String description,
    required String category,
    required String venue,
    required DateTime startTime,
    required DateTime endTime,
    required int capacity,
    required int rsvpCount,
    required int checkInCount,
    required String checkInCode,
    required String accentHex,
    String? registrationUrl,
    required int createdByUserId,
    required bool isFeatured,
    required DateTime createdAt,
  }) : super._(
         id: id,
         clubId: clubId,
         clubName: clubName,
         title: title,
         description: description,
         category: category,
         venue: venue,
         startTime: startTime,
         endTime: endTime,
         capacity: capacity,
         rsvpCount: rsvpCount,
         checkInCount: checkInCount,
         checkInCode: checkInCode,
         accentHex: accentHex,
         registrationUrl: registrationUrl,
         createdByUserId: createdByUserId,
         isFeatured: isFeatured,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusEvent copyWith({
    Object? id = _Undefined,
    int? clubId,
    String? clubName,
    String? title,
    String? description,
    String? category,
    String? venue,
    DateTime? startTime,
    DateTime? endTime,
    int? capacity,
    int? rsvpCount,
    int? checkInCount,
    String? checkInCode,
    String? accentHex,
    Object? registrationUrl = _Undefined,
    int? createdByUserId,
    bool? isFeatured,
    DateTime? createdAt,
  }) {
    return CampusEvent(
      id: id is int? ? id : this.id,
      clubId: clubId ?? this.clubId,
      clubName: clubName ?? this.clubName,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      venue: venue ?? this.venue,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      capacity: capacity ?? this.capacity,
      rsvpCount: rsvpCount ?? this.rsvpCount,
      checkInCount: checkInCount ?? this.checkInCount,
      checkInCode: checkInCode ?? this.checkInCode,
      accentHex: accentHex ?? this.accentHex,
      registrationUrl: registrationUrl is String?
          ? registrationUrl
          : this.registrationUrl,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
