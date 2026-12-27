/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hello_serverpod_client/src/protocol/campus_event.dart'
    as _ixro42qz;
import 'package:hello_serverpod_client/src/protocol/club.dart' as _i8aspfxk;
import 'package:hello_serverpod_client/src/protocol/event_attendance.dart'
    as _i7oucud2;
import 'package:hello_serverpod_client/src/protocol/event_detail.dart'
    as _i152pwme;
import 'package:hello_serverpod_client/src/protocol/handoff_item.dart'
    as _ikdu3pjm;
import 'package:hello_serverpod_client/src/protocol/ideas/idea.dart'
    as _iygbz4re;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'api_exception.dart' as _iozummgq;
import 'auth_response.dart' as _iuyz7l8a;
import 'campus_event.dart' as _ieh998j0;
import 'campus_stats.dart' as _iqtttd7u;
import 'campus_user.dart' as _ibtwdjb5;
import 'check_in_result.dart' as _ix74tk69;
import 'club.dart' as _iejnculi;
import 'club_bookmark.dart' as _iil5131r;
import 'event_attendance.dart' as _i79vwhas;
import 'event_detail.dart' as _i16vrxu6;
import 'event_rsvp.dart' as _it1gnu2n;
import 'handoff_item.dart' as _itxkojb4;
import 'ideas/idea.dart' as _it64ixt2;
import 'user_profile.dart' as _ir2mn8w1;
import 'user_session.dart' as _i83vr064;
export 'api_exception.dart';
export 'auth_response.dart';
export 'campus_event.dart';
export 'campus_stats.dart';
export 'campus_user.dart';
export 'check_in_result.dart';
export 'club.dart';
export 'club_bookmark.dart';
export 'event_attendance.dart';
export 'event_detail.dart';
export 'event_rsvp.dart';
export 'handoff_item.dart';
export 'ideas/idea.dart';
export 'user_profile.dart';
export 'user_session.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iozummgq.ApiException>,
          _isc.getType<_iuyz7l8a.AuthResponse>,
          _isc.getType<_ieh998j0.CampusEvent>,
          _isc.getType<_iqtttd7u.CampusStats>,
          _isc.getType<_ibtwdjb5.CampusUser>,
          _isc.getType<_ix74tk69.CheckInResult>,
          _isc.getType<_iejnculi.Club>,
          _isc.getType<_iil5131r.ClubBookmark>,
          _isc.getType<_i79vwhas.EventAttendance>,
          _isc.getType<_i16vrxu6.EventDetail>,
          _isc.getType<_it1gnu2n.EventRsvp>,
          _isc.getType<_itxkojb4.HandoffItem>,
          _isc.getType<_it64ixt2.Idea>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_i83vr064.UserSession>,
          _isc.getType<_iozummgq.ApiException?>,
          _isc.getType<_iuyz7l8a.AuthResponse?>,
          _isc.getType<_ieh998j0.CampusEvent?>,
          _isc.getType<_iqtttd7u.CampusStats?>,
          _isc.getType<_ibtwdjb5.CampusUser?>,
          _isc.getType<_ix74tk69.CheckInResult?>,
          _isc.getType<_iejnculi.Club?>,
          _isc.getType<_iil5131r.ClubBookmark?>,
          _isc.getType<_i79vwhas.EventAttendance?>,
          _isc.getType<_i16vrxu6.EventDetail?>,
          _isc.getType<_it1gnu2n.EventRsvp?>,
          _isc.getType<_itxkojb4.HandoffItem?>,
          _isc.getType<_it64ixt2.Idea?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_i83vr064.UserSession?>,
          _isc.getType<List<_i8aspfxk.Club>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_i152pwme.EventDetail>>,
          _isc.getType<List<_i7oucud2.EventAttendance>>,
          _isc.getType<List<_ixro42qz.CampusEvent>>,
          _isc.getType<List<_ikdu3pjm.HandoffItem>>,
          _isc.getType<List<_iygbz4re.Idea>>,
        ],
        modules: const [],
        classNames: const [
          'ApiException',
          'AuthResponse',
          'CampusEvent',
          'CampusStats',
          'CampusUser',
          'CheckInResult',
          'Club',
          'ClubBookmark',
          'EventAttendance',
          'EventDetail',
          'EventRsvp',
          'HandoffItem',
          'Idea',
          'UserProfile',
          'UserSession',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iozummgq.ApiException) {
      return _iozummgq.ApiException.fromJson(data) as T;
    }
    if (t == _iuyz7l8a.AuthResponse) {
      return _iuyz7l8a.AuthResponse.fromJson(data) as T;
    }
    if (t == _ieh998j0.CampusEvent) {
      return _ieh998j0.CampusEvent.fromJson(data) as T;
    }
    if (t == _iqtttd7u.CampusStats) {
      return _iqtttd7u.CampusStats.fromJson(data) as T;
    }
    if (t == _ibtwdjb5.CampusUser) {
      return _ibtwdjb5.CampusUser.fromJson(data) as T;
    }
    if (t == _ix74tk69.CheckInResult) {
      return _ix74tk69.CheckInResult.fromJson(data) as T;
    }
    if (t == _iejnculi.Club) {
      return _iejnculi.Club.fromJson(data) as T;
    }
    if (t == _iil5131r.ClubBookmark) {
      return _iil5131r.ClubBookmark.fromJson(data) as T;
    }
    if (t == _i79vwhas.EventAttendance) {
      return _i79vwhas.EventAttendance.fromJson(data) as T;
    }
    if (t == _i16vrxu6.EventDetail) {
      return _i16vrxu6.EventDetail.fromJson(data) as T;
    }
    if (t == _it1gnu2n.EventRsvp) {
      return _it1gnu2n.EventRsvp.fromJson(data) as T;
    }
    if (t == _itxkojb4.HandoffItem) {
      return _itxkojb4.HandoffItem.fromJson(data) as T;
    }
    if (t == _it64ixt2.Idea) {
      return _it64ixt2.Idea.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _i83vr064.UserSession) {
      return _i83vr064.UserSession.fromJson(data) as T;
    }
    if (t == _isc.getType<_iozummgq.ApiException?>()) {
      return (data != null ? _iozummgq.ApiException.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuyz7l8a.AuthResponse?>()) {
      return (data != null ? _iuyz7l8a.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieh998j0.CampusEvent?>()) {
      return (data != null ? _ieh998j0.CampusEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqtttd7u.CampusStats?>()) {
      return (data != null ? _iqtttd7u.CampusStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibtwdjb5.CampusUser?>()) {
      return (data != null ? _ibtwdjb5.CampusUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix74tk69.CheckInResult?>()) {
      return (data != null ? _ix74tk69.CheckInResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iejnculi.Club?>()) {
      return (data != null ? _iejnculi.Club.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iil5131r.ClubBookmark?>()) {
      return (data != null ? _iil5131r.ClubBookmark.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i79vwhas.EventAttendance?>()) {
      return (data != null ? _i79vwhas.EventAttendance.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i16vrxu6.EventDetail?>()) {
      return (data != null ? _i16vrxu6.EventDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it1gnu2n.EventRsvp?>()) {
      return (data != null ? _it1gnu2n.EventRsvp.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itxkojb4.HandoffItem?>()) {
      return (data != null ? _itxkojb4.HandoffItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it64ixt2.Idea?>()) {
      return (data != null ? _it64ixt2.Idea.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i83vr064.UserSession?>()) {
      return (data != null ? _i83vr064.UserSession.fromJson(data) : null) as T;
    }
    if (t == List<_i8aspfxk.Club>) {
      return (data as List).map((e) => deserialize<_i8aspfxk.Club>(e)).toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i152pwme.EventDetail>) {
      return (data as List)
              .map((e) => deserialize<_i152pwme.EventDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i7oucud2.EventAttendance>) {
      return (data as List)
              .map((e) => deserialize<_i7oucud2.EventAttendance>(e))
              .toList()
          as T;
    }
    if (t == List<_ixro42qz.CampusEvent>) {
      return (data as List)
              .map((e) => deserialize<_ixro42qz.CampusEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ikdu3pjm.HandoffItem>) {
      return (data as List)
              .map((e) => deserialize<_ikdu3pjm.HandoffItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iygbz4re.Idea>) {
      return (data as List).map((e) => deserialize<_iygbz4re.Idea>(e)).toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iozummgq.ApiException => 'ApiException',
      _iuyz7l8a.AuthResponse => 'AuthResponse',
      _ieh998j0.CampusEvent => 'CampusEvent',
      _iqtttd7u.CampusStats => 'CampusStats',
      _ibtwdjb5.CampusUser => 'CampusUser',
      _ix74tk69.CheckInResult => 'CheckInResult',
      _iejnculi.Club => 'Club',
      _iil5131r.ClubBookmark => 'ClubBookmark',
      _i79vwhas.EventAttendance => 'EventAttendance',
      _i16vrxu6.EventDetail => 'EventDetail',
      _it1gnu2n.EventRsvp => 'EventRsvp',
      _itxkojb4.HandoffItem => 'HandoffItem',
      _it64ixt2.Idea => 'Idea',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _i83vr064.UserSession => 'UserSession',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'hello_serverpod.',
        '',
      );
    }

    switch (data) {
      case _iozummgq.ApiException():
        return 'ApiException';
      case _iuyz7l8a.AuthResponse():
        return 'AuthResponse';
      case _ieh998j0.CampusEvent():
        return 'CampusEvent';
      case _iqtttd7u.CampusStats():
        return 'CampusStats';
      case _ibtwdjb5.CampusUser():
        return 'CampusUser';
      case _ix74tk69.CheckInResult():
        return 'CheckInResult';
      case _iejnculi.Club():
        return 'Club';
      case _iil5131r.ClubBookmark():
        return 'ClubBookmark';
      case _i79vwhas.EventAttendance():
        return 'EventAttendance';
      case _i16vrxu6.EventDetail():
        return 'EventDetail';
      case _it1gnu2n.EventRsvp():
        return 'EventRsvp';
      case _itxkojb4.HandoffItem():
        return 'HandoffItem';
      case _it64ixt2.Idea():
        return 'Idea';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _i83vr064.UserSession():
        return 'UserSession';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ApiException') {
      return deserialize<_iozummgq.ApiException>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_iuyz7l8a.AuthResponse>(data['data']);
    }
    if (dataClassName == 'CampusEvent') {
      return deserialize<_ieh998j0.CampusEvent>(data['data']);
    }
    if (dataClassName == 'CampusStats') {
      return deserialize<_iqtttd7u.CampusStats>(data['data']);
    }
    if (dataClassName == 'CampusUser') {
      return deserialize<_ibtwdjb5.CampusUser>(data['data']);
    }
    if (dataClassName == 'CheckInResult') {
      return deserialize<_ix74tk69.CheckInResult>(data['data']);
    }
    if (dataClassName == 'Club') {
      return deserialize<_iejnculi.Club>(data['data']);
    }
    if (dataClassName == 'ClubBookmark') {
      return deserialize<_iil5131r.ClubBookmark>(data['data']);
    }
    if (dataClassName == 'EventAttendance') {
      return deserialize<_i79vwhas.EventAttendance>(data['data']);
    }
    if (dataClassName == 'EventDetail') {
      return deserialize<_i16vrxu6.EventDetail>(data['data']);
    }
    if (dataClassName == 'EventRsvp') {
      return deserialize<_it1gnu2n.EventRsvp>(data['data']);
    }
    if (dataClassName == 'HandoffItem') {
      return deserialize<_itxkojb4.HandoffItem>(data['data']);
    }
    if (dataClassName == 'Idea') {
      return deserialize<_it64ixt2.Idea>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'UserSession') {
      return deserialize<_i83vr064.UserSession>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'hello_serverpod';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
