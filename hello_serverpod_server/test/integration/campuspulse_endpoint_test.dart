import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('CampusPulse full-stack endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'seeds realistic clubs, events, and live stats on first call',
      () async {
        final clubs = await endpoints.club.list(
          sessionBuilder,
          includePending: false,
        );
        expect(clubs.length, greaterThanOrEqualTo(7));
        expect(clubs.every((c) => c.approvalStatus == 'approved'), isTrue);

        final allClubs = await endpoints.club.list(
          sessionBuilder,
          includePending: true,
        );
        expect(allClubs.any((c) => c.approvalStatus == 'pending'), isTrue);

        final events = await endpoints.event.list(
        sessionBuilder,
        timeframe: 'all',
      );
        expect(events.length, greaterThanOrEqualTo(7));

        final stats = await endpoints.event.stats(sessionBuilder);
        expect(stats.totalClubs, equals(clubs.length));
        expect(stats.pendingClubs, greaterThanOrEqualTo(1));
        expect(stats.openRecruitments, greaterThanOrEqualTo(4));
      },
    );

    test('supports registration, login, RSVP, QR check-in, and RBAC', () async {
      // Register a fresh student
      final auth = await endpoints.auth.register(
        sessionBuilder,
        'Test Student',
        'test.student@campus.edu',
        'secure123',
        'Electronics',
        2029,
      );
      expect(auth.user.role, equals('student'));
      expect(auth.token, isNotEmpty);

      // Login with same credentials
      final login = await endpoints.auth.login(
        sessionBuilder,
        'test.student@campus.edu',
        'secure123',
      );
      expect(login.user.email, equals('test.student@campus.edu'));

      // Wrong password rejected
      await expectLater(
        () => endpoints.auth.login(
          sessionBuilder,
          'test.student@campus.edu',
          'wrongpass',
        ),
        throwsA(isA<ApiException>()),
      );

      // RSVP toggle
      final events = await endpoints.event.list(
        sessionBuilder,
        token: auth.token,
        timeframe: 'all',
      );
      final target = events.first.event;
      final beforeCount = target.rsvpCount;
      final rsvped = await endpoints.event.toggleRsvp(
        sessionBuilder,
        auth.token,
        target.id!,
      );
      expect(rsvped.hasRsvped, isTrue);
      expect(rsvped.event.rsvpCount, equals(beforeCount + 1));

      // Check-in by code + duplicate protection
      final firstCheck = await endpoints.event.checkIn(
        sessionBuilder,
        auth.token,
        target.checkInCode.toLowerCase(),
      );
      expect(firstCheck.success, isTrue);
      expect(firstCheck.alreadyCheckedIn, isFalse);

      final secondCheck = await endpoints.event.checkIn(
        sessionBuilder,
        auth.token,
        target.checkInCode,
      );
      expect(secondCheck.alreadyCheckedIn, isTrue);

      // Student cannot read private club handoff vault
      await expectLater(
        () => endpoints.handoff.list(sessionBuilder, auth.token, target.clubId),
        throwsA(isA<ApiException>()),
      );

      // Student cannot export event attendees CSV
      await expectLater(
        () => endpoints.event.exportAttendeesCsv(
          sessionBuilder,
          auth.token,
          target.id!,
        ),
        throwsA(isA<ApiException>()),
      );

      // Club Lead CAN read handoff vault, create items, and export CSV
      final leadAuth = await endpoints.auth.demoLogin(
        sessionBuilder,
        'club_lead',
      );
      final managedClubId = leadAuth.user.managedClubId!;
      final createdItem = await endpoints.handoff.create(
        sessionBuilder,
        leadAuth.token,
        clubId: managedClubId,
        itemType: 'checklist',
        title: 'Handover test item',
        content: 'Verify repo ownership transfer.',
        academicYear: '2026-27',
      );
      expect(createdItem.id, isNotNull);

      final toggled = await endpoints.handoff.toggleComplete(
        sessionBuilder,
        leadAuth.token,
        createdItem.id!,
      );
      expect(toggled.isCompleted, isTrue);

      final csv = await endpoints.event.exportAttendeesCsv(
        sessionBuilder,
        leadAuth.token,
        target.id!,
      );
      expect(csv, contains('Name,Email,Checked In At (UTC)'));
      expect(csv, contains('test.student@campus.edu'));
    });

    test(
      'Council Admin can approve pending clubs and publish events',
      () async {
        final adminAuth = await endpoints.auth.demoLogin(
          sessionBuilder,
          'admin',
        );
        final pending = (await endpoints.club.list(
          sessionBuilder,
          includePending: true,
        )).firstWhere((c) => c.approvalStatus == 'pending');

        final approved = await endpoints.club.setApproval(
          sessionBuilder,
          adminAuth.token,
          clubId: pending.id!,
          approvalStatus: 'approved',
          isFeatured: true,
        );
        expect(approved.approvalStatus, equals('approved'));
        expect(approved.isFeatured, isTrue);

        final now = DateTime.now().toUtc();
        final event = await endpoints.event.create(
          sessionBuilder,
          adminAuth.token,
          clubId: approved.id!,
          title: 'Zero-Waste Campus Workshop',
          description: 'Plan a plastic-free college fest.',
          category: 'Social',
          venue: 'Eco Lawn',
          startTime: now.add(const Duration(days: 3)),
          endTime: now.add(const Duration(days: 3, hours: 2)),
          capacity: 80,
        );
        expect(event.checkInCode.length, equals(6));
      },
    );
  });
}
