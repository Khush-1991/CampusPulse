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

abstract class EventRsvp
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventRsvp._({
    this.id,
    required this.eventId,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.createdAt,
  });

  factory EventRsvp({
    int? id,
    required int eventId,
    required int userId,
    required String userName,
    required String userEmail,
    required DateTime createdAt,
  }) = _EventRsvpImpl;

  factory EventRsvp.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventRsvp(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as int,
      userId: jsonSerialization['userId'] as int,
      userName: jsonSerialization['userName'] as String,
      userEmail: jsonSerialization['userEmail'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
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

  DateTime createdAt;

  /// Returns a shallow copy of this [EventRsvp]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventRsvp copyWith({
    int? id,
    int? eventId,
    int? userId,
    String? userName,
    String? userEmail,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventRsvp',
      if (id != null) 'id': id,
      'eventId': eventId,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventRsvp',
      if (id != null) 'id': id,
      'eventId': eventId,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventRsvpImpl extends EventRsvp {
  _EventRsvpImpl({
    int? id,
    required int eventId,
    required int userId,
    required String userName,
    required String userEmail,
    required DateTime createdAt,
  }) : super._(
         id: id,
         eventId: eventId,
         userId: userId,
         userName: userName,
         userEmail: userEmail,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [EventRsvp]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventRsvp copyWith({
    Object? id = _Undefined,
    int? eventId,
    int? userId,
    String? userName,
    String? userEmail,
    DateTime? createdAt,
  }) {
    return EventRsvp(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
