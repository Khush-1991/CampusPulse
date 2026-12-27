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
import 'package:hello_serverpod_client/src/protocol/auth_response.dart'
    as _ipobneum;
import 'package:hello_serverpod_client/src/protocol/campus_event.dart'
    as _ixro42qz;
import 'package:hello_serverpod_client/src/protocol/campus_stats.dart'
    as _iene49jb;
import 'package:hello_serverpod_client/src/protocol/check_in_result.dart'
    as _ipbr6a49;
import 'package:hello_serverpod_client/src/protocol/club.dart' as _i8aspfxk;
import 'package:hello_serverpod_client/src/protocol/event_attendance.dart'
    as _i7oucud2;
import 'package:hello_serverpod_client/src/protocol/event_detail.dart'
    as _i152pwme;
import 'package:hello_serverpod_client/src/protocol/handoff_item.dart'
    as _ikdu3pjm;
import 'package:hello_serverpod_client/src/protocol/ideas/idea.dart'
    as _iygbz4re;
import 'package:hello_serverpod_client/src/protocol/user_profile.dart'
    as _inbyi6jm;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Handles college-email authentication, session tokens, and demo role sign-in.
/// {@category Endpoint}
class EndpointAuth extends _isc.EndpointRef {
  EndpointAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Registers a new student account and returns an authenticated session.
  _ida.Future<_ipobneum.AuthResponse> register(
    String name,
    String email,
    String password,
    String department,
    int graduationYear,
  ) => caller.callServerEndpoint<_ipobneum.AuthResponse>(
    'auth',
    'register',
    {
      'name': name,
      'email': email,
      'password': password,
      'department': department,
      'graduationYear': graduationYear,
    },
  );

  /// Signs in with email and password.
  _ida.Future<_ipobneum.AuthResponse> login(
    String email,
    String password,
  ) => caller.callServerEndpoint<_ipobneum.AuthResponse>(
    'auth',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Convenience sign-in for hackathon demo accounts ('student', 'club_lead', 'admin').
  _ida.Future<_ipobneum.AuthResponse> demoLogin(String role) =>
      caller.callServerEndpoint<_ipobneum.AuthResponse>(
        'auth',
        'demoLogin',
        {'role': role},
      );

  /// Returns the currently authenticated user's profile, or null if invalid.
  _ida.Future<_inbyi6jm.UserProfile?> me(String token) =>
      caller.callServerEndpoint<_inbyi6jm.UserProfile?>(
        'auth',
        'me',
        {'token': token},
      );

  /// Ends the active session token.
  _ida.Future<bool> logout(String token) => caller.callServerEndpoint<bool>(
    'auth',
    'logout',
    {'token': token},
  );
}

/// Club directory, recruitment management, bookmarks, and council approvals.
/// {@category Endpoint}
class EndpointClub extends _isc.EndpointRef {
  EndpointClub(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'club';

  /// Lists clubs with optional category, recruitment status, and search filters.
  _ida.Future<List<_i8aspfxk.Club>> list({
    String? category,
    String? search,
    String? recruitmentStatus,
    required bool includePending,
  }) => caller.callServerEndpoint<List<_i8aspfxk.Club>>(
    'club',
    'list',
    {
      'category': category,
      'search': search,
      'recruitmentStatus': recruitmentStatus,
      'includePending': includePending,
    },
  );

  /// Gets a single club by ID.
  _ida.Future<_i8aspfxk.Club?> getById(int id) =>
      caller.callServerEndpoint<_i8aspfxk.Club?>(
        'club',
        'getById',
        {'id': id},
      );

  /// Proposes a new club (pending for students/leads; approved immediately for admins).
  _ida.Future<_i8aspfxk.Club> create(
    String token, {
    required String name,
    required String category,
    required String tagline,
    required String description,
    required String colorHex,
    required String iconName,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
  }) => caller.callServerEndpoint<_i8aspfxk.Club>(
    'club',
    'create',
    {
      'token': token,
      'name': name,
      'category': category,
      'tagline': tagline,
      'description': description,
      'colorHex': colorHex,
      'iconName': iconName,
      'whatsappUrl': whatsappUrl,
      'instagramHandle': instagramHandle,
      'discordUrl': discordUrl,
      'websiteUrl': websiteUrl,
    },
  );

  /// Updates a club's live recruitment status, deadline, roles, and apply link.
  _ida.Future<_i8aspfxk.Club> updateRecruitment(
    String token, {
    required int clubId,
    required String status,
    DateTime? deadline,
    String? roles,
    String? url,
    String? notes,
  }) => caller.callServerEndpoint<_i8aspfxk.Club>(
    'club',
    'updateRecruitment',
    {
      'token': token,
      'clubId': clubId,
      'status': status,
      'deadline': deadline,
      'roles': roles,
      'url': url,
      'notes': notes,
    },
  );

  /// Updates a club's tagline, description, and social links.
  _ida.Future<_i8aspfxk.Club> updateSocials(
    String token, {
    required int clubId,
    required String tagline,
    required String description,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
  }) => caller.callServerEndpoint<_i8aspfxk.Club>(
    'club',
    'updateSocials',
    {
      'token': token,
      'clubId': clubId,
      'tagline': tagline,
      'description': description,
      'whatsappUrl': whatsappUrl,
      'instagramHandle': instagramHandle,
      'discordUrl': discordUrl,
      'websiteUrl': websiteUrl,
    },
  );

  /// Council Admin action to approve, reject, or feature a club.
  _ida.Future<_i8aspfxk.Club> setApproval(
    String token, {
    required int clubId,
    required String approvalStatus,
    required bool isFeatured,
  }) => caller.callServerEndpoint<_i8aspfxk.Club>(
    'club',
    'setApproval',
    {
      'token': token,
      'clubId': clubId,
      'approvalStatus': approvalStatus,
      'isFeatured': isFeatured,
    },
  );

  /// Toggles a bookmark for a club. Returns true if now bookmarked.
  _ida.Future<bool> toggleBookmark(
    String token,
    int clubId,
  ) => caller.callServerEndpoint<bool>(
    'club',
    'toggleBookmark',
    {
      'token': token,
      'clubId': clubId,
    },
  );

  /// Returns IDs of clubs bookmarked by the signed-in user.
  _ida.Future<List<int>> myBookmarkIds(String token) =>
      caller.callServerEndpoint<List<int>>(
        'club',
        'myBookmarkIds',
        {'token': token},
      );

  /// Returns full club records bookmarked by the signed-in user.
  _ida.Future<List<_i8aspfxk.Club>> myBookmarks(String token) =>
      caller.callServerEndpoint<List<_i8aspfxk.Club>>(
        'club',
        'myBookmarks',
        {'token': token},
      );
}

/// Events feed, 1-click RSVPs, fast QR check-ins, CSV export, and campus stats.
/// {@category Endpoint}
class EndpointEvent extends _isc.EndpointRef {
  EndpointEvent(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'event';

  /// Lists campus events enriched with the caller's RSVP and check-in state.
  _ida.Future<List<_i152pwme.EventDetail>> list({
    String? token,
    String? category,
    int? clubId,
    required String timeframe,
  }) => caller.callServerEndpoint<List<_i152pwme.EventDetail>>(
    'event',
    'list',
    {
      'token': token,
      'category': category,
      'clubId': clubId,
      'timeframe': timeframe,
    },
  );

  /// Creates a new campus event with an auto-generated unique check-in code.
  _ida.Future<_ixro42qz.CampusEvent> create(
    String token, {
    required int clubId,
    required String title,
    required String description,
    required String category,
    required String venue,
    required DateTime startTime,
    required DateTime endTime,
    required int capacity,
    String? registrationUrl,
  }) => caller.callServerEndpoint<_ixro42qz.CampusEvent>(
    'event',
    'create',
    {
      'token': token,
      'clubId': clubId,
      'title': title,
      'description': description,
      'category': category,
      'venue': venue,
      'startTime': startTime,
      'endTime': endTime,
      'capacity': capacity,
      'registrationUrl': registrationUrl,
    },
  );

  /// Toggles RSVP state for the signed-in user and updates the event count.
  _ida.Future<_i152pwme.EventDetail> toggleRsvp(
    String token,
    int eventId,
  ) => caller.callServerEndpoint<_i152pwme.EventDetail>(
    'event',
    'toggleRsvp',
    {
      'token': token,
      'eventId': eventId,
    },
  );

  /// Performs fast 1-tap attendance check-in using a 6-character event code.
  _ida.Future<_ipbr6a49.CheckInResult> checkIn(
    String token,
    String checkInCode,
  ) => caller.callServerEndpoint<_ipbr6a49.CheckInResult>(
    'event',
    'checkIn',
    {
      'token': token,
      'checkInCode': checkInCode,
    },
  );

  /// Lists checked-in attendees for an event (club lead or Council Admin only).
  _ida.Future<List<_i7oucud2.EventAttendance>> attendees(
    String token,
    int eventId,
  ) => caller.callServerEndpoint<List<_i7oucud2.EventAttendance>>(
    'event',
    'attendees',
    {
      'token': token,
      'eventId': eventId,
    },
  );

  /// Exports event attendance as RFC-4180 CSV (club lead or Council Admin only).
  _ida.Future<String> exportAttendeesCsv(
    String token,
    int eventId,
  ) => caller.callServerEndpoint<String>(
    'event',
    'exportAttendeesCsv',
    {
      'token': token,
      'eventId': eventId,
    },
  );

  /// Lists events the signed-in user has RSVP'd to.
  _ida.Future<List<_i152pwme.EventDetail>> myRsvps(String token) =>
      caller.callServerEndpoint<List<_i152pwme.EventDetail>>(
        'event',
        'myRsvps',
        {'token': token},
      );

  /// Lists events the signed-in user has verified attendance for.
  _ida.Future<List<_ixro42qz.CampusEvent>> myAttendance(String token) =>
      caller.callServerEndpoint<List<_ixro42qz.CampusEvent>>(
        'event',
        'myAttendance',
        {'token': token},
      );

  /// Returns live aggregated campus statistics for the hero banner & admin view.
  _ida.Future<_iene49jb.CampusStats> stats() =>
      caller.callServerEndpoint<_iene49jb.CampusStats>(
        'event',
        'stats',
        {},
      );

  /// Deletes an event (club lead for own club or Council Admin).
  _ida.Future<bool> delete(
    String token,
    int eventId,
  ) => caller.callServerEndpoint<bool>(
    'event',
    'delete',
    {
      'token': token,
      'eventId': eventId,
    },
  );
}

/// Private senior-to-junior club continuity space for rosters, reports, docs,
/// checklists, and handover notes.
/// {@category Endpoint}
class EndpointHandoff extends _isc.EndpointRef {
  EndpointHandoff(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'handoff';

  /// Lists all handoff items for a club (club lead or Council Admin only).
  _ida.Future<List<_ikdu3pjm.HandoffItem>> list(
    String token,
    int clubId,
  ) => caller.callServerEndpoint<List<_ikdu3pjm.HandoffItem>>(
    'handoff',
    'list',
    {
      'token': token,
      'clubId': clubId,
    },
  );

  /// Adds a new item to the club's private handoff space.
  _ida.Future<_ikdu3pjm.HandoffItem> create(
    String token, {
    required int clubId,
    required String itemType,
    required String title,
    required String content,
    String? externalUrl,
    required String academicYear,
  }) => caller.callServerEndpoint<_ikdu3pjm.HandoffItem>(
    'handoff',
    'create',
    {
      'token': token,
      'clubId': clubId,
      'itemType': itemType,
      'title': title,
      'content': content,
      'externalUrl': externalUrl,
      'academicYear': academicYear,
    },
  );

  /// Toggles completion status on a handoff checklist/report item.
  _ida.Future<_ikdu3pjm.HandoffItem> toggleComplete(
    String token,
    int itemId,
  ) => caller.callServerEndpoint<_ikdu3pjm.HandoffItem>(
    'handoff',
    'toggleComplete',
    {
      'token': token,
      'itemId': itemId,
    },
  );

  /// Deletes a handoff item.
  _ida.Future<bool> delete(
    String token,
    int itemId,
  ) => caller.callServerEndpoint<bool>(
    'handoff',
    'delete',
    {
      'token': token,
      'itemId': itemId,
    },
  );
}

/// A small database-backed API for collecting and discovering project ideas.
/// {@category Endpoint}
class EndpointIdea extends _isc.EndpointRef {
  EndpointIdea(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'idea';

  /// Stores an idea and returns the saved database row.
  _ida.Future<_iygbz4re.Idea> create(
    String title,
    String category,
  ) => caller.callServerEndpoint<_iygbz4re.Idea>(
    'idea',
    'create',
    {
      'title': title,
      'category': category,
    },
  );

  /// Lists the most recently created ideas.
  _ida.Future<List<_iygbz4re.Idea>> list() =>
      caller.callServerEndpoint<List<_iygbz4re.Idea>>(
        'idea',
        'list',
        {},
      );

  /// Returns a saved idea, creating a seed idea on an empty database.
  _ida.Future<_iygbz4re.Idea> random() =>
      caller.callServerEndpoint<_iygbz4re.Idea>(
        'idea',
        'random',
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAuth auth = EndpointAuth(this);

  late final EndpointClub club = EndpointClub(this);

  late final EndpointEvent event = EndpointEvent(this);

  late final EndpointHandoff handoff = EndpointHandoff(this);

  late final EndpointIdea idea = EndpointIdea(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'auth': auth,
    'club': club,
    'event': event,
    'handoff': handoff,
    'idea': idea,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
