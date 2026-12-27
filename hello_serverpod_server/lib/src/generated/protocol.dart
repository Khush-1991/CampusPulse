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
import 'package:hello_serverpod_server/src/generated/campus_event.dart'
    as _imc6pvnl;
import 'package:hello_serverpod_server/src/generated/club.dart' as _iip2la69;
import 'package:hello_serverpod_server/src/generated/event_attendance.dart'
    as _izv6zjrp;
import 'package:hello_serverpod_server/src/generated/event_detail.dart'
    as _i4wc2jl6;
import 'package:hello_serverpod_server/src/generated/handoff_item.dart'
    as _i93prxzm;
import 'package:hello_serverpod_server/src/generated/ideas/idea.dart'
    as _iuxbenx8;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iozummgq.ApiException>,
          _is.getType<_iuyz7l8a.AuthResponse>,
          _is.getType<_ieh998j0.CampusEvent>,
          _is.getType<_iqtttd7u.CampusStats>,
          _is.getType<_ibtwdjb5.CampusUser>,
          _is.getType<_ix74tk69.CheckInResult>,
          _is.getType<_iejnculi.Club>,
          _is.getType<_iil5131r.ClubBookmark>,
          _is.getType<_i79vwhas.EventAttendance>,
          _is.getType<_i16vrxu6.EventDetail>,
          _is.getType<_it1gnu2n.EventRsvp>,
          _is.getType<_itxkojb4.HandoffItem>,
          _is.getType<_it64ixt2.Idea>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_i83vr064.UserSession>,
          _is.getType<_iozummgq.ApiException?>,
          _is.getType<_iuyz7l8a.AuthResponse?>,
          _is.getType<_ieh998j0.CampusEvent?>,
          _is.getType<_iqtttd7u.CampusStats?>,
          _is.getType<_ibtwdjb5.CampusUser?>,
          _is.getType<_ix74tk69.CheckInResult?>,
          _is.getType<_iejnculi.Club?>,
          _is.getType<_iil5131r.ClubBookmark?>,
          _is.getType<_i79vwhas.EventAttendance?>,
          _is.getType<_i16vrxu6.EventDetail?>,
          _is.getType<_it1gnu2n.EventRsvp?>,
          _is.getType<_itxkojb4.HandoffItem?>,
          _is.getType<_it64ixt2.Idea?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<_i83vr064.UserSession?>,
          _is.getType<List<_iip2la69.Club>>,
          _is.getType<List<int>>,
          _is.getType<List<_i4wc2jl6.EventDetail>>,
          _is.getType<List<_izv6zjrp.EventAttendance>>,
          _is.getType<List<_imc6pvnl.CampusEvent>>,
          _is.getType<List<_i93prxzm.HandoffItem>>,
          _is.getType<List<_iuxbenx8.Idea>>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'campus_event',
      dartName: 'CampusEvent',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'clubId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'clubName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'venue',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'startTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'endTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'capacity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rsvpCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'checkInCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'checkInCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'accentHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'registrationUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isFeatured',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'campus_event_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'checkInCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'campus_user',
      dartName: 'CampusUser',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'passwordHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'passwordSalt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'department',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'graduationYear',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'managedClubId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'campus_user_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'club',
      dartName: 'Club',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tagline',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'iconName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'memberCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'approvalStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isFeatured',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'leadEmail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'leadName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'whatsappUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'instagramHandle',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'discordUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'websiteUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'recruitmentStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recruitmentDeadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'recruitmentRoles',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'recruitmentUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'recruitmentNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'club_slug_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'club_bookmark',
      dartName: 'ClubBookmark',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'clubId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'club_bookmark_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'clubId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'event_attendance',
      dartName: 'EventAttendance',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'userEmail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'checkedInAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'event_attendance_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'event_rsvp',
      dartName: 'EventRsvp',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'userEmail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'event_rsvp_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'handoff_item',
      dartName: 'HandoffItem',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'clubId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'itemType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'externalUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'authorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isCompleted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'academicYear',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'idea',
      dartName: 'Idea',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_session',
      dartName: 'UserSession',
      schema: 'public',
      module: 'hello_serverpod',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'token',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_session_token_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'token',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_iozummgq.ApiException?>()) {
      return (data != null ? _iozummgq.ApiException.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuyz7l8a.AuthResponse?>()) {
      return (data != null ? _iuyz7l8a.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ieh998j0.CampusEvent?>()) {
      return (data != null ? _ieh998j0.CampusEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqtttd7u.CampusStats?>()) {
      return (data != null ? _iqtttd7u.CampusStats.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibtwdjb5.CampusUser?>()) {
      return (data != null ? _ibtwdjb5.CampusUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix74tk69.CheckInResult?>()) {
      return (data != null ? _ix74tk69.CheckInResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iejnculi.Club?>()) {
      return (data != null ? _iejnculi.Club.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iil5131r.ClubBookmark?>()) {
      return (data != null ? _iil5131r.ClubBookmark.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i79vwhas.EventAttendance?>()) {
      return (data != null ? _i79vwhas.EventAttendance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i16vrxu6.EventDetail?>()) {
      return (data != null ? _i16vrxu6.EventDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it1gnu2n.EventRsvp?>()) {
      return (data != null ? _it1gnu2n.EventRsvp.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itxkojb4.HandoffItem?>()) {
      return (data != null ? _itxkojb4.HandoffItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it64ixt2.Idea?>()) {
      return (data != null ? _it64ixt2.Idea.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i83vr064.UserSession?>()) {
      return (data != null ? _i83vr064.UserSession.fromJson(data) : null) as T;
    }
    if (t == List<_iip2la69.Club>) {
      return (data as List).map((e) => deserialize<_iip2la69.Club>(e)).toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i4wc2jl6.EventDetail>) {
      return (data as List)
              .map((e) => deserialize<_i4wc2jl6.EventDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_izv6zjrp.EventAttendance>) {
      return (data as List)
              .map((e) => deserialize<_izv6zjrp.EventAttendance>(e))
              .toList()
          as T;
    }
    if (t == List<_imc6pvnl.CampusEvent>) {
      return (data as List)
              .map((e) => deserialize<_imc6pvnl.CampusEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_i93prxzm.HandoffItem>) {
      return (data as List)
              .map((e) => deserialize<_i93prxzm.HandoffItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iuxbenx8.Idea>) {
      return (data as List).map((e) => deserialize<_iuxbenx8.Idea>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ieh998j0.CampusEvent:
        return _ieh998j0.CampusEvent.t;
      case _ibtwdjb5.CampusUser:
        return _ibtwdjb5.CampusUser.t;
      case _iejnculi.Club:
        return _iejnculi.Club.t;
      case _iil5131r.ClubBookmark:
        return _iil5131r.ClubBookmark.t;
      case _i79vwhas.EventAttendance:
        return _i79vwhas.EventAttendance.t;
      case _it1gnu2n.EventRsvp:
        return _it1gnu2n.EventRsvp.t;
      case _itxkojb4.HandoffItem:
        return _itxkojb4.HandoffItem.t;
      case _it64ixt2.Idea:
        return _it64ixt2.Idea.t;
      case _i83vr064.UserSession:
        return _i83vr064.UserSession.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
