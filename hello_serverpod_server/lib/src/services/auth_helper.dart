import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Shared authentication and role-based access control helpers.
class AuthHelper {
  static final _random = Random.secure();
  static const _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// Generates a cryptographically secure random hex string.
  static String generateToken([int bytes = 24]) {
    final buffer = StringBuffer();
    for (var i = 0; i < bytes; i++) {
      buffer.write(_random.nextInt(256).toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }

  /// Generates a short human-friendly uppercase check-in code.
  static String generateCheckInCode([int length = 6]) {
    return List.generate(
      length,
      (_) => _codeAlphabet[_random.nextInt(_codeAlphabet.length)],
    ).join();
  }

  /// Produces a salted SHA-256 hash using iterative stretching.
  static String hashPassword(String password, String salt) {
    List<int> bytes = utf8.encode('$salt:$password');
    for (var i = 0; i < 1000; i++) {
      bytes = sha256.convert(bytes).bytes;
    }
    return base64Url.encode(bytes);
  }

  /// Constant-time string comparison for password hashes.
  static bool verifyPassword(
    String password,
    String salt,
    String expectedHash,
  ) {
    final actual = hashPassword(password, salt);
    if (actual.length != expectedHash.length) return false;
    var diff = 0;
    for (var i = 0; i < actual.length; i++) {
      diff |= actual.codeUnitAt(i) ^ expectedHash.codeUnitAt(i);
    }
    return diff == 0;
  }

  /// Converts a [CampusUser] database row to a safe [UserProfile] DTO.
  static UserProfile toProfile(CampusUser user) {
    return UserProfile(
      id: user.id!,
      name: user.name,
      email: user.email,
      role: user.role,
      department: user.department,
      graduationYear: user.graduationYear,
      managedClubId: user.managedClubId,
      createdAt: user.createdAt,
    );
  }

  /// Creates and persists a 7-day [UserSession] for [user].
  static Future<AuthResponse> createSession(
    Session session,
    CampusUser user,
  ) async {
    final now = DateTime.now().toUtc();
    final token = generateToken(24);
    await UserSession.db.insertRow(
      session,
      UserSession(
        token: token,
        userId: user.id!,
        expiresAt: now.add(const Duration(days: 7)),
        createdAt: now,
      ),
    );
    return AuthResponse(
      token: token,
      user: toProfile(user),
    );
  }

  /// Resolves an optional token into a [CampusUser], returning null if invalid or expired.
  static Future<CampusUser?> getOptionalUser(
    Session session,
    String? token,
  ) async {
    if (token == null || token.trim().isEmpty) return null;
    final userSession = await UserSession.db.findFirstRow(
      session,
      where: (t) => t.token.equals(token.trim()),
    );
    if (userSession == null) return null;
    if (userSession.expiresAt.isBefore(DateTime.now().toUtc())) {
      await UserSession.db.deleteRow(session, userSession);
      return null;
    }
    return CampusUser.db.findById(session, userSession.userId);
  }

  /// Ensures a valid authenticated user is present.
  static Future<CampusUser> requireUser(
    Session session,
    String? token,
  ) async {
    final user = await getOptionalUser(session, token);
    if (user == null) {
      throw ApiException(message: 'Please sign in to continue.');
    }
    return user;
  }

  /// Ensures the caller is a Council Admin.
  static Future<CampusUser> requireAdmin(
    Session session,
    String? token,
  ) async {
    final user = await requireUser(session, token);
    if (user.role != 'admin') {
      throw ApiException(message: 'Clubs Council admin access is required.');
    }
    return user;
  }

  /// Ensures the caller is either a Council Admin or the lead for [clubId].
  static Future<CampusUser> requireClubAccess(
    Session session,
    String? token,
    int clubId,
  ) async {
    final user = await requireUser(session, token);
    if (user.role == 'admin') return user;
    if (user.role == 'club_lead' && user.managedClubId == clubId) return user;
    throw ApiException(
      message:
          'Only this club\'s lead or a Council Admin can perform this action.',
    );
  }
}
