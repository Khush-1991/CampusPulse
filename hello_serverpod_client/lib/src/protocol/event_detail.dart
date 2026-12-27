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

abstract class EventDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventDetail._({
    required this.event,
    required this.hasRsvped,
    required this.hasCheckedIn,
  });

  factory EventDetail({
    required _ieh998j0.CampusEvent event,
    required bool hasRsvped,
    required bool hasCheckedIn,
  }) = _EventDetailImpl;

  factory EventDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventDetail(
      event: _irfvbxxn.Protocol().deserialize<_ieh998j0.CampusEvent>(
        jsonSerialization['event'],
      ),
      hasRsvped: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasRsvped'],
      ),
      hasCheckedIn: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasCheckedIn'],
      ),
    );
  }

  _ieh998j0.CampusEvent event;

  bool hasRsvped;

  bool hasCheckedIn;

  /// Returns a shallow copy of this [EventDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventDetail copyWith({
    _ieh998j0.CampusEvent? event,
    bool? hasRsvped,
    bool? hasCheckedIn,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventDetail',
      'event': event.toJson(),
      'hasRsvped': hasRsvped,
      'hasCheckedIn': hasCheckedIn,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventDetail',
      'event': event.toJsonForProtocol(),
      'hasRsvped': hasRsvped,
      'hasCheckedIn': hasCheckedIn,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EventDetailImpl extends EventDetail {
  _EventDetailImpl({
    required _ieh998j0.CampusEvent event,
    required bool hasRsvped,
    required bool hasCheckedIn,
  }) : super._(
         event: event,
         hasRsvped: hasRsvped,
         hasCheckedIn: hasCheckedIn,
       );

  /// Returns a shallow copy of this [EventDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventDetail copyWith({
    _ieh998j0.CampusEvent? event,
    bool? hasRsvped,
    bool? hasCheckedIn,
  }) {
    return EventDetail(
      event: event ?? this.event.copyWith(),
      hasRsvped: hasRsvped ?? this.hasRsvped,
      hasCheckedIn: hasCheckedIn ?? this.hasCheckedIn,
    );
  }
}
