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
import 'package:hello_serverpod_client/src/protocol/protocol.dart' as _irfvbxxn;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'campus_event.dart' as _ieh998j0;
import 'event_attendance.dart' as _i79vwhas;

abstract class CheckInResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CheckInResult._({
    required this.success,
    required this.alreadyCheckedIn,
    required this.message,
    required this.event,
    this.attendance,
  });

  factory CheckInResult({
    required bool success,
    required bool alreadyCheckedIn,
    required String message,
    required _ieh998j0.CampusEvent event,
    _i79vwhas.EventAttendance? attendance,
  }) = _CheckInResultImpl;

  factory CheckInResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return CheckInResult(
      success: _isc.BoolJsonExtension.fromJson(jsonSerialization['success']),
      alreadyCheckedIn: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['alreadyCheckedIn'],
      ),
      message: jsonSerialization['message'] as String,
      event: _irfvbxxn.Protocol().deserialize<_ieh998j0.CampusEvent>(
        jsonSerialization['event'],
      ),
      attendance: jsonSerialization['attendance'] == null
          ? null
          : _irfvbxxn.Protocol().deserialize<_i79vwhas.EventAttendance>(
              jsonSerialization['attendance'],
            ),
    );
  }

  bool success;

  bool alreadyCheckedIn;

  String message;

  _ieh998j0.CampusEvent event;

  _i79vwhas.EventAttendance? attendance;

  /// Returns a shallow copy of this [CheckInResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CheckInResult copyWith({
    bool? success,
    bool? alreadyCheckedIn,
    String? message,
    _ieh998j0.CampusEvent? event,
    _i79vwhas.EventAttendance? attendance =
        const _UndefinedCheckInResult$attendance(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CheckInResult',
      'success': success,
      'alreadyCheckedIn': alreadyCheckedIn,
      'message': message,
      'event': event.toJson(),
      if (attendance != null) 'attendance': attendance?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CheckInResult',
      'success': success,
      'alreadyCheckedIn': alreadyCheckedIn,
      'message': message,
      'event': event.toJsonForProtocol(),
      if (attendance != null) 'attendance': attendance?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCheckInResult$attendance extends _isc.UndefinedSentinel
    implements _i79vwhas.EventAttendance {
  const _UndefinedCheckInResult$attendance();
}

class _CheckInResultImpl extends CheckInResult {
  _CheckInResultImpl({
    required bool success,
    required bool alreadyCheckedIn,
    required String message,
    required _ieh998j0.CampusEvent event,
    _i79vwhas.EventAttendance? attendance,
  }) : super._(
         success: success,
         alreadyCheckedIn: alreadyCheckedIn,
         message: message,
         event: event,
         attendance: attendance,
       );

  /// Returns a shallow copy of this [CheckInResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CheckInResult copyWith({
    bool? success,
    bool? alreadyCheckedIn,
    String? message,
    _ieh998j0.CampusEvent? event,
    _i79vwhas.EventAttendance? attendance =
        const _UndefinedCheckInResult$attendance(),
  }) {
    return CheckInResult(
      success: success ?? this.success,
      alreadyCheckedIn: alreadyCheckedIn ?? this.alreadyCheckedIn,
      message: message ?? this.message,
      event: event ?? this.event.copyWith(),
      attendance: attendance is _isc.UndefinedSentinel
          ? this.attendance?.copyWith()
          : attendance,
    );
  }
}
