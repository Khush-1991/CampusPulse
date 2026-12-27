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

abstract class Club
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Club._({
    this.id,
    required this.name,
    required this.slug,
    required this.category,
    required this.tagline,
    required this.description,
    required this.colorHex,
    required this.iconName,
    required this.memberCount,
    required this.approvalStatus,
    required this.isFeatured,
    required this.leadEmail,
    required this.leadName,
    this.whatsappUrl,
    this.instagramHandle,
    this.discordUrl,
    this.websiteUrl,
    required this.recruitmentStatus,
    this.recruitmentDeadline,
    this.recruitmentRoles,
    this.recruitmentUrl,
    this.recruitmentNotes,
    required this.createdAt,
  });

  factory Club({
    int? id,
    required String name,
    required String slug,
    required String category,
    required String tagline,
    required String description,
    required String colorHex,
    required String iconName,
    required int memberCount,
    required String approvalStatus,
    required bool isFeatured,
    required String leadEmail,
    required String leadName,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
    required String recruitmentStatus,
    DateTime? recruitmentDeadline,
    String? recruitmentRoles,
    String? recruitmentUrl,
    String? recruitmentNotes,
    required DateTime createdAt,
  }) = _ClubImpl;

  factory Club.fromJson(Map<String, dynamic> jsonSerialization) {
    return Club(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      category: jsonSerialization['category'] as String,
      tagline: jsonSerialization['tagline'] as String,
      description: jsonSerialization['description'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      iconName: jsonSerialization['iconName'] as String,
      memberCount: jsonSerialization['memberCount'] as int,
      approvalStatus: jsonSerialization['approvalStatus'] as String,
      isFeatured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isFeatured'],
      ),
      leadEmail: jsonSerialization['leadEmail'] as String,
      leadName: jsonSerialization['leadName'] as String,
      whatsappUrl: jsonSerialization['whatsappUrl'] as String?,
      instagramHandle: jsonSerialization['instagramHandle'] as String?,
      discordUrl: jsonSerialization['discordUrl'] as String?,
      websiteUrl: jsonSerialization['websiteUrl'] as String?,
      recruitmentStatus: jsonSerialization['recruitmentStatus'] as String,
      recruitmentDeadline: jsonSerialization['recruitmentDeadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['recruitmentDeadline'],
            ),
      recruitmentRoles: jsonSerialization['recruitmentRoles'] as String?,
      recruitmentUrl: jsonSerialization['recruitmentUrl'] as String?,
      recruitmentNotes: jsonSerialization['recruitmentNotes'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String slug;

  String category;

  String tagline;

  String description;

  String colorHex;

  String iconName;

  int memberCount;

  String approvalStatus;

  bool isFeatured;

  String leadEmail;

  String leadName;

  String? whatsappUrl;

  String? instagramHandle;

  String? discordUrl;

  String? websiteUrl;

  String recruitmentStatus;

  DateTime? recruitmentDeadline;

  String? recruitmentRoles;

  String? recruitmentUrl;

  String? recruitmentNotes;

  DateTime createdAt;

  /// Returns a shallow copy of this [Club]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Club copyWith({
    int? id,
    String? name,
    String? slug,
    String? category,
    String? tagline,
    String? description,
    String? colorHex,
    String? iconName,
    int? memberCount,
    String? approvalStatus,
    bool? isFeatured,
    String? leadEmail,
    String? leadName,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
    String? recruitmentStatus,
    DateTime? recruitmentDeadline = const _isc.$UndefinedDateTime(),
    String? recruitmentRoles,
    String? recruitmentUrl,
    String? recruitmentNotes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Club',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'category': category,
      'tagline': tagline,
      'description': description,
      'colorHex': colorHex,
      'iconName': iconName,
      'memberCount': memberCount,
      'approvalStatus': approvalStatus,
      'isFeatured': isFeatured,
      'leadEmail': leadEmail,
      'leadName': leadName,
      if (whatsappUrl != null) 'whatsappUrl': whatsappUrl,
      if (instagramHandle != null) 'instagramHandle': instagramHandle,
      if (discordUrl != null) 'discordUrl': discordUrl,
      if (websiteUrl != null) 'websiteUrl': websiteUrl,
      'recruitmentStatus': recruitmentStatus,
      if (recruitmentDeadline != null)
        'recruitmentDeadline': recruitmentDeadline?.toJson(),
      if (recruitmentRoles != null) 'recruitmentRoles': recruitmentRoles,
      if (recruitmentUrl != null) 'recruitmentUrl': recruitmentUrl,
      if (recruitmentNotes != null) 'recruitmentNotes': recruitmentNotes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Club',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'category': category,
      'tagline': tagline,
      'description': description,
      'colorHex': colorHex,
      'iconName': iconName,
      'memberCount': memberCount,
      'approvalStatus': approvalStatus,
      'isFeatured': isFeatured,
      'leadEmail': leadEmail,
      'leadName': leadName,
      if (whatsappUrl != null) 'whatsappUrl': whatsappUrl,
      if (instagramHandle != null) 'instagramHandle': instagramHandle,
      if (discordUrl != null) 'discordUrl': discordUrl,
      if (websiteUrl != null) 'websiteUrl': websiteUrl,
      'recruitmentStatus': recruitmentStatus,
      if (recruitmentDeadline != null)
        'recruitmentDeadline': recruitmentDeadline?.toJson(),
      if (recruitmentRoles != null) 'recruitmentRoles': recruitmentRoles,
      if (recruitmentUrl != null) 'recruitmentUrl': recruitmentUrl,
      if (recruitmentNotes != null) 'recruitmentNotes': recruitmentNotes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClubImpl extends Club {
  _ClubImpl({
    int? id,
    required String name,
    required String slug,
    required String category,
    required String tagline,
    required String description,
    required String colorHex,
    required String iconName,
    required int memberCount,
    required String approvalStatus,
    required bool isFeatured,
    required String leadEmail,
    required String leadName,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
    required String recruitmentStatus,
    DateTime? recruitmentDeadline,
    String? recruitmentRoles,
    String? recruitmentUrl,
    String? recruitmentNotes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         category: category,
         tagline: tagline,
         description: description,
         colorHex: colorHex,
         iconName: iconName,
         memberCount: memberCount,
         approvalStatus: approvalStatus,
         isFeatured: isFeatured,
         leadEmail: leadEmail,
         leadName: leadName,
         whatsappUrl: whatsappUrl,
         instagramHandle: instagramHandle,
         discordUrl: discordUrl,
         websiteUrl: websiteUrl,
         recruitmentStatus: recruitmentStatus,
         recruitmentDeadline: recruitmentDeadline,
         recruitmentRoles: recruitmentRoles,
         recruitmentUrl: recruitmentUrl,
         recruitmentNotes: recruitmentNotes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Club]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Club copyWith({
    Object? id = _Undefined,
    String? name,
    String? slug,
    String? category,
    String? tagline,
    String? description,
    String? colorHex,
    String? iconName,
    int? memberCount,
    String? approvalStatus,
    bool? isFeatured,
    String? leadEmail,
    String? leadName,
    Object? whatsappUrl = _Undefined,
    Object? instagramHandle = _Undefined,
    Object? discordUrl = _Undefined,
    Object? websiteUrl = _Undefined,
    String? recruitmentStatus,
    DateTime? recruitmentDeadline = const _isc.$UndefinedDateTime(),
    Object? recruitmentRoles = _Undefined,
    Object? recruitmentUrl = _Undefined,
    Object? recruitmentNotes = _Undefined,
    DateTime? createdAt,
  }) {
    return Club(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      category: category ?? this.category,
      tagline: tagline ?? this.tagline,
      description: description ?? this.description,
      colorHex: colorHex ?? this.colorHex,
      iconName: iconName ?? this.iconName,
      memberCount: memberCount ?? this.memberCount,
      approvalStatus: approvalStatus ?? this.approvalStatus,
      isFeatured: isFeatured ?? this.isFeatured,
      leadEmail: leadEmail ?? this.leadEmail,
      leadName: leadName ?? this.leadName,
      whatsappUrl: whatsappUrl is String? ? whatsappUrl : this.whatsappUrl,
      instagramHandle: instagramHandle is String?
          ? instagramHandle
          : this.instagramHandle,
      discordUrl: discordUrl is String? ? discordUrl : this.discordUrl,
      websiteUrl: websiteUrl is String? ? websiteUrl : this.websiteUrl,
      recruitmentStatus: recruitmentStatus ?? this.recruitmentStatus,
      recruitmentDeadline: recruitmentDeadline is _isc.UndefinedSentinel
          ? this.recruitmentDeadline
          : recruitmentDeadline,
      recruitmentRoles: recruitmentRoles is String?
          ? recruitmentRoles
          : this.recruitmentRoles,
      recruitmentUrl: recruitmentUrl is String?
          ? recruitmentUrl
          : this.recruitmentUrl,
      recruitmentNotes: recruitmentNotes is String?
          ? recruitmentNotes
          : this.recruitmentNotes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
