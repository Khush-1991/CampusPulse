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

abstract class CampusStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusStats._({
    required this.totalClubs,
    required this.pendingClubs,
    required this.upcomingEvents,
    required this.openRecruitments,
    required this.totalRsvps,
    required this.totalCheckIns,
  });

  factory CampusStats({
    required int totalClubs,
    required int pendingClubs,
    required int upcomingEvents,
    required int openRecruitments,
    required int totalRsvps,
    required int totalCheckIns,
  }) = _CampusStatsImpl;

  factory CampusStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusStats(
      totalClubs: jsonSerialization['totalClubs'] as int,
      pendingClubs: jsonSerialization['pendingClubs'] as int,
      upcomingEvents: jsonSerialization['upcomingEvents'] as int,
      openRecruitments: jsonSerialization['openRecruitments'] as int,
      totalRsvps: jsonSerialization['totalRsvps'] as int,
      totalCheckIns: jsonSerialization['totalCheckIns'] as int,
    );
  }

  int totalClubs;

  int pendingClubs;

  int upcomingEvents;

  int openRecruitments;

  int totalRsvps;

  int totalCheckIns;

  /// Returns a shallow copy of this [CampusStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusStats copyWith({
    int? totalClubs,
    int? pendingClubs,
    int? upcomingEvents,
    int? openRecruitments,
    int? totalRsvps,
    int? totalCheckIns,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusStats',
      'totalClubs': totalClubs,
      'pendingClubs': pendingClubs,
      'upcomingEvents': upcomingEvents,
      'openRecruitments': openRecruitments,
      'totalRsvps': totalRsvps,
      'totalCheckIns': totalCheckIns,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusStats',
      'totalClubs': totalClubs,
      'pendingClubs': pendingClubs,
      'upcomingEvents': upcomingEvents,
      'openRecruitments': openRecruitments,
      'totalRsvps': totalRsvps,
      'totalCheckIns': totalCheckIns,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CampusStatsImpl extends CampusStats {
  _CampusStatsImpl({
    required int totalClubs,
    required int pendingClubs,
    required int upcomingEvents,
    required int openRecruitments,
    required int totalRsvps,
    required int totalCheckIns,
  }) : super._(
         totalClubs: totalClubs,
         pendingClubs: pendingClubs,
         upcomingEvents: upcomingEvents,
         openRecruitments: openRecruitments,
         totalRsvps: totalRsvps,
         totalCheckIns: totalCheckIns,
       );

  /// Returns a shallow copy of this [CampusStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusStats copyWith({
    int? totalClubs,
    int? pendingClubs,
    int? upcomingEvents,
    int? openRecruitments,
    int? totalRsvps,
    int? totalCheckIns,
  }) {
    return CampusStats(
      totalClubs: totalClubs ?? this.totalClubs,
      pendingClubs: pendingClubs ?? this.pendingClubs,
      upcomingEvents: upcomingEvents ?? this.upcomingEvents,
      openRecruitments: openRecruitments ?? this.openRecruitments,
      totalRsvps: totalRsvps ?? this.totalRsvps,
      totalCheckIns: totalCheckIns ?? this.totalCheckIns,
    );
  }
}
