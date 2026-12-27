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
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/auth_endpoint.dart' as _iyggisn2;
import '../endpoints/club_endpoint.dart' as _i2t636zb;
import '../endpoints/event_endpoint.dart' as _icw8lb6p;
import '../endpoints/handoff_endpoint.dart' as _in712qd3;
import '../ideas/idea_endpoint.dart' as _i4cjlrah;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'auth': _iyggisn2.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'club': _i2t636zb.ClubEndpoint()
        ..initialize(
          server,
          'club',
          null,
        ),
      'event': _icw8lb6p.EventEndpoint()
        ..initialize(
          server,
          'event',
          null,
        ),
      'handoff': _in712qd3.HandoffEndpoint()
        ..initialize(
          server,
          'handoff',
          null,
        ),
      'idea': _i4cjlrah.IdeaEndpoint()
        ..initialize(
          server,
          'idea',
          null,
        ),
    };
    connectors['auth'] = _is.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'department': _is.ParameterDescription(
              name: 'department',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'graduationYear': _is.ParameterDescription(
              name: 'graduationYear',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).register(
                session,
                params['name'],
                params['email'],
                params['password'],
                params['department'],
                params['graduationYear'],
              ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).login(
                session,
                params['email'],
                params['password'],
              ),
        ),
        'demoLogin': _is.MethodConnector(
          name: 'demoLogin',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['auth'] as _iyggisn2.AuthEndpoint).demoLogin(
                    session,
                    params['role'],
                  ),
        ),
        'me': _is.MethodConnector(
          name: 'me',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).me(
                session,
                params['token'],
              ),
        ),
        'logout': _is.MethodConnector(
          name: 'logout',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).logout(
                session,
                params['token'],
              ),
        ),
      },
    );
    connectors['club'] = _is.EndpointConnector(
      name: 'club',
      endpoint: endpoints['club']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'recruitmentStatus': _is.ParameterDescription(
              name: 'recruitmentStatus',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'includePending': _is.ParameterDescription(
              name: 'includePending',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['club'] as _i2t636zb.ClubEndpoint).list(
                session,
                category: params['category'],
                search: params['search'],
                recruitmentStatus: params['recruitmentStatus'],
                includePending: params['includePending'],
              ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['club'] as _i2t636zb.ClubEndpoint).getById(
                session,
                params['id'],
              ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tagline': _is.ParameterDescription(
              name: 'tagline',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'colorHex': _is.ParameterDescription(
              name: 'colorHex',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'iconName': _is.ParameterDescription(
              name: 'iconName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'whatsappUrl': _is.ParameterDescription(
              name: 'whatsappUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'instagramHandle': _is.ParameterDescription(
              name: 'instagramHandle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'discordUrl': _is.ParameterDescription(
              name: 'discordUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'websiteUrl': _is.ParameterDescription(
              name: 'websiteUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['club'] as _i2t636zb.ClubEndpoint).create(
                session,
                params['token'],
                name: params['name'],
                category: params['category'],
                tagline: params['tagline'],
                description: params['description'],
                colorHex: params['colorHex'],
                iconName: params['iconName'],
                whatsappUrl: params['whatsappUrl'],
                instagramHandle: params['instagramHandle'],
                discordUrl: params['discordUrl'],
                websiteUrl: params['websiteUrl'],
              ),
        ),
        'updateRecruitment': _is.MethodConnector(
          name: 'updateRecruitment',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'roles': _is.ParameterDescription(
              name: 'roles',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'url': _is.ParameterDescription(
              name: 'url',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['club'] as _i2t636zb.ClubEndpoint)
                  .updateRecruitment(
                    session,
                    params['token'],
                    clubId: params['clubId'],
                    status: params['status'],
                    deadline: params['deadline'],
                    roles: params['roles'],
                    url: params['url'],
                    notes: params['notes'],
                  ),
        ),
        'updateSocials': _is.MethodConnector(
          name: 'updateSocials',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'tagline': _is.ParameterDescription(
              name: 'tagline',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'whatsappUrl': _is.ParameterDescription(
              name: 'whatsappUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'instagramHandle': _is.ParameterDescription(
              name: 'instagramHandle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'discordUrl': _is.ParameterDescription(
              name: 'discordUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'websiteUrl': _is.ParameterDescription(
              name: 'websiteUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['club'] as _i2t636zb.ClubEndpoint).updateSocials(
                    session,
                    params['token'],
                    clubId: params['clubId'],
                    tagline: params['tagline'],
                    description: params['description'],
                    whatsappUrl: params['whatsappUrl'],
                    instagramHandle: params['instagramHandle'],
                    discordUrl: params['discordUrl'],
                    websiteUrl: params['websiteUrl'],
                  ),
        ),
        'setApproval': _is.MethodConnector(
          name: 'setApproval',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'approvalStatus': _is.ParameterDescription(
              name: 'approvalStatus',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isFeatured': _is.ParameterDescription(
              name: 'isFeatured',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['club'] as _i2t636zb.ClubEndpoint).setApproval(
                    session,
                    params['token'],
                    clubId: params['clubId'],
                    approvalStatus: params['approvalStatus'],
                    isFeatured: params['isFeatured'],
                  ),
        ),
        'toggleBookmark': _is.MethodConnector(
          name: 'toggleBookmark',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['club'] as _i2t636zb.ClubEndpoint).toggleBookmark(
                    session,
                    params['token'],
                    params['clubId'],
                  ),
        ),
        'myBookmarkIds': _is.MethodConnector(
          name: 'myBookmarkIds',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['club'] as _i2t636zb.ClubEndpoint).myBookmarkIds(
                    session,
                    params['token'],
                  ),
        ),
        'myBookmarks': _is.MethodConnector(
          name: 'myBookmarks',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['club'] as _i2t636zb.ClubEndpoint).myBookmarks(
                    session,
                    params['token'],
                  ),
        ),
      },
    );
    connectors['event'] = _is.EndpointConnector(
      name: 'event',
      endpoint: endpoints['event']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'timeframe': _is.ParameterDescription(
              name: 'timeframe',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).list(
                session,
                token: params['token'],
                category: params['category'],
                clubId: params['clubId'],
                timeframe: params['timeframe'],
              ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'venue': _is.ParameterDescription(
              name: 'venue',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'startTime': _is.ParameterDescription(
              name: 'startTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'endTime': _is.ParameterDescription(
              name: 'endTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'capacity': _is.ParameterDescription(
              name: 'capacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'registrationUrl': _is.ParameterDescription(
              name: 'registrationUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).create(
                session,
                params['token'],
                clubId: params['clubId'],
                title: params['title'],
                description: params['description'],
                category: params['category'],
                venue: params['venue'],
                startTime: params['startTime'],
                endTime: params['endTime'],
                capacity: params['capacity'],
                registrationUrl: params['registrationUrl'],
              ),
        ),
        'toggleRsvp': _is.MethodConnector(
          name: 'toggleRsvp',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).toggleRsvp(
                    session,
                    params['token'],
                    params['eventId'],
                  ),
        ),
        'checkIn': _is.MethodConnector(
          name: 'checkIn',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'checkInCode': _is.ParameterDescription(
              name: 'checkInCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).checkIn(
                    session,
                    params['token'],
                    params['checkInCode'],
                  ),
        ),
        'attendees': _is.MethodConnector(
          name: 'attendees',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).attendees(
                    session,
                    params['token'],
                    params['eventId'],
                  ),
        ),
        'exportAttendeesCsv': _is.MethodConnector(
          name: 'exportAttendeesCsv',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint)
                  .exportAttendeesCsv(
                    session,
                    params['token'],
                    params['eventId'],
                  ),
        ),
        'myRsvps': _is.MethodConnector(
          name: 'myRsvps',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).myRsvps(
                    session,
                    params['token'],
                  ),
        ),
        'myAttendance': _is.MethodConnector(
          name: 'myAttendance',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).myAttendance(
                    session,
                    params['token'],
                  ),
        ),
        'stats': _is.MethodConnector(
          name: 'stats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).stats(
                session,
              ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).delete(
                session,
                params['token'],
                params['eventId'],
              ),
        ),
      },
    );
    connectors['handoff'] = _is.EndpointConnector(
      name: 'handoff',
      endpoint: endpoints['handoff']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['handoff'] as _in712qd3.HandoffEndpoint).list(
                    session,
                    params['token'],
                    params['clubId'],
                  ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clubId': _is.ParameterDescription(
              name: 'clubId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'itemType': _is.ParameterDescription(
              name: 'itemType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'externalUrl': _is.ParameterDescription(
              name: 'externalUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'academicYear': _is.ParameterDescription(
              name: 'academicYear',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['handoff'] as _in712qd3.HandoffEndpoint).create(
                    session,
                    params['token'],
                    clubId: params['clubId'],
                    itemType: params['itemType'],
                    title: params['title'],
                    content: params['content'],
                    externalUrl: params['externalUrl'],
                    academicYear: params['academicYear'],
                  ),
        ),
        'toggleComplete': _is.MethodConnector(
          name: 'toggleComplete',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'itemId': _is.ParameterDescription(
              name: 'itemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['handoff'] as _in712qd3.HandoffEndpoint)
                  .toggleComplete(
                    session,
                    params['token'],
                    params['itemId'],
                  ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'itemId': _is.ParameterDescription(
              name: 'itemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['handoff'] as _in712qd3.HandoffEndpoint).delete(
                    session,
                    params['token'],
                    params['itemId'],
                  ),
        ),
      },
    );
    connectors['idea'] = _is.EndpointConnector(
      name: 'idea',
      endpoint: endpoints['idea']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _i4cjlrah.IdeaEndpoint).create(
                session,
                params['title'],
                params['category'],
              ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['idea'] as _i4cjlrah.IdeaEndpoint).list(session),
        ),
        'random': _is.MethodConnector(
          name: 'random',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['idea'] as _i4cjlrah.IdeaEndpoint).random(session),
        ),
      },
    );
  }
}
