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

abstract class CampusUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusUser._({
    this.id,
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.passwordSalt,
    required this.role,
    required this.department,
    required this.graduationYear,
    this.managedClubId,
    required this.createdAt,
  });

  factory CampusUser({
    int? id,
    required String name,
    required String email,
    required String passwordHash,
    required String passwordSalt,
    required String role,
    required String department,
    required int graduationYear,
    int? managedClubId,
    required DateTime createdAt,
  }) = _CampusUserImpl;

  factory CampusUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusUser(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      passwordSalt: jsonSerialization['passwordSalt'] as String,
      role: jsonSerialization['role'] as String,
      department: jsonSerialization['department'] as String,
      graduationYear: jsonSerialization['graduationYear'] as int,
      managedClubId: jsonSerialization['managedClubId'] as int?,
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

  String email;

  String passwordHash;

  String passwordSalt;

  String role;

  String department;

  int graduationYear;

  int? managedClubId;

  DateTime createdAt;

  /// Returns a shallow copy of this [CampusUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusUser copyWith({
    int? id,
    String? name,
    String? email,
    String? passwordHash,
    String? passwordSalt,
    String? role,
    String? department,
    int? graduationYear,
    int? managedClubId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusUser',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'passwordHash': passwordHash,
      'passwordSalt': passwordSalt,
      'role': role,
      'department': department,
      'graduationYear': graduationYear,
      if (managedClubId != null) 'managedClubId': managedClubId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusUser',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'passwordHash': passwordHash,
      'passwordSalt': passwordSalt,
      'role': role,
      'department': department,
      'graduationYear': graduationYear,
      if (managedClubId != null) 'managedClubId': managedClubId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusUserImpl extends CampusUser {
  _CampusUserImpl({
    int? id,
    required String name,
    required String email,
    required String passwordHash,
    required String passwordSalt,
    required String role,
    required String department,
    required int graduationYear,
    int? managedClubId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         email: email,
         passwordHash: passwordHash,
         passwordSalt: passwordSalt,
         role: role,
         department: department,
         graduationYear: graduationYear,
         managedClubId: managedClubId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusUser copyWith({
    Object? id = _Undefined,
    String? name,
    String? email,
    String? passwordHash,
    String? passwordSalt,
    String? role,
    String? department,
    int? graduationYear,
    Object? managedClubId = _Undefined,
    DateTime? createdAt,
  }) {
    return CampusUser(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      passwordSalt: passwordSalt ?? this.passwordSalt,
      role: role ?? this.role,
      department: department ?? this.department,
      graduationYear: graduationYear ?? this.graduationYear,
      managedClubId: managedClubId is int? ? managedClubId : this.managedClubId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
