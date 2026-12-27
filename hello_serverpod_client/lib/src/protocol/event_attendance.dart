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

abstract class EventAttendance
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      checkedInAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['checkedInAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int eventId;

  int userId;

  String userName;

  String userEmail;

  DateTime checkedInAt;

  /// Returns a shallow copy of this [EventAttendance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
