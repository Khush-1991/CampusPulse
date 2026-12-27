import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/seed_service.dart';

/// Handles college-email authentication, session tokens, and demo role sign-in.
class AuthEndpoint extends Endpoint {
  /// Registers a new student account and returns an authenticated session.
  Future<AuthResponse> register(
    Session session,
    String name,
    String email,
    String password,
    String department,
    int graduationYear,
  ) async {
    await SeedService.ensureSeeded(session);
    final cleanedName = name.trim();
    final cleanedEmail = email.trim().toLowerCase();
    final cleanedDepartment = department.trim().isEmpty
        ? 'General'
        : department.trim();

    if (cleanedName.length < 2) {
      throw ApiException(message: 'Please enter your full name.');
    }
    if (!cleanedEmail.contains('@') || !cleanedEmail.contains('.')) {
      throw ApiException(
        message: 'Please enter a valid college email address.',
      );
    }
    if (password.length < 6) {
      throw ApiException(
        message: 'Password must be at least 6 characters long.',
      );
    }
    if (graduationYear < 2024 || graduationYear > 2035) {
      throw ApiException(
        message: 'Please enter a valid graduation year (2024–2035).',
      );
    }

    final existing = await CampusUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanedEmail),
    );
    if (existing != null) {
      throw ApiException(message: 'An account with this email already exists.');
    }

    final salt = AuthHelper.generateToken(12);
    final hash = AuthHelper.hashPassword(password, salt);
    final user = await CampusUser.db.insertRow(
      session,
      CampusUser(
        name: cleanedName,
        email: cleanedEmail,
        passwordHash: hash,
        passwordSalt: salt,
        role: 'student',
        department: cleanedDepartment,
        graduationYear: graduationYear,
        managedClubId: null,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return AuthHelper.createSession(session, user);
  }

  /// Signs in with email and password.
  Future<AuthResponse> login(
    Session session,
    String email,
    String password,
  ) async {
    await SeedService.ensureSeeded(session);
    final cleanedEmail = email.trim().toLowerCase();
    final user = await CampusUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanedEmail),
    );
    if (user == null ||
        !AuthHelper.verifyPassword(
          password,
          user.passwordSalt,
          user.passwordHash,
        )) {
      throw ApiException(message: 'Invalid email or password.');
    }
    return AuthHelper.createSession(session, user);
  }

  /// Convenience sign-in for hackathon demo accounts ('student', 'club_lead', 'admin').
  Future<AuthResponse> demoLogin(Session session, String role) async {
    await SeedService.ensureSeeded(session);
    final email = switch (role) {
      'student' => 'student@campus.edu',
      'club_lead' => 'lead@campus.edu',
      'admin' => 'admin@campus.edu',
      _ => throw ApiException(message: 'Unknown demo role: $role'),
    };
    final user = await CampusUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
    if (user == null) {
      throw ApiException(message: 'Demo account is unavailable.');
    }
    return AuthHelper.createSession(session, user);
  }

  /// Returns the currently authenticated user's profile, or null if invalid.
  Future<UserProfile?> me(Session session, String token) async {
    await SeedService.ensureSeeded(session);
    final user = await AuthHelper.getOptionalUser(session, token);
    return user == null ? null : AuthHelper.toProfile(user);
  }

  /// Ends the active session token.
  Future<bool> logout(Session session, String token) async {
    final existing = await UserSession.db.findFirstRow(
      session,
      where: (t) => t.token.equals(token.trim()),
    );
    if (existing != null) {
      await UserSession.db.deleteRow(session, existing);
    }
    return true;
  }
}
