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

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.department,
    required this.graduationYear,
    this.managedClubId,
    required this.createdAt,
  });

  factory UserProfile({
    required int id,
    required String name,
    required String email,
    required String role,
    required String department,
    required int graduationYear,
    int? managedClubId,
    required DateTime createdAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      role: jsonSerialization['role'] as String,
      department: jsonSerialization['department'] as String,
      graduationYear: jsonSerialization['graduationYear'] as int,
      managedClubId: jsonSerialization['managedClubId'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  String name;

  String email;

  String role;

  String department;

  int graduationYear;

  int? managedClubId;

  DateTime createdAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    String? department,
    int? graduationYear,
    int? managedClubId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      'id': id,
      'name': name,
      'email': email,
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
      '__className__': 'UserProfile',
      'id': id,
      'name': name,
      'email': email,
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

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    required int id,
    required String name,
    required String email,
    required String role,
    required String department,
    required int graduationYear,
    int? managedClubId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         email: email,
         role: role,
         department: department,
         graduationYear: graduationYear,
         managedClubId: managedClubId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    String? department,
    int? graduationYear,
    Object? managedClubId = _Undefined,
    DateTime? createdAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      department: department ?? this.department,
      graduationYear: graduationYear ?? this.graduationYear,
      managedClubId: managedClubId is int? ? managedClubId : this.managedClubId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
