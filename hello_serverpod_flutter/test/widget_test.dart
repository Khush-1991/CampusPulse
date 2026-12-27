// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_serverpod/main.dart';
import 'package:hello_serverpod/state/app_controller.dart';
import 'package:hello_serverpod/theme/campus_theme.dart';
import 'package:hello_serverpod/utils/web_helpers.dart';
import 'package:hello_serverpod/widgets/common_widgets.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

void main() {
  testWidgets('CampusPulseShell renders navigation and switches tabs', (
    tester,
  ) async {
    final controller = AppController();
    await tester.pumpWidget(CampusPulseApp(controller: controller));
    await tester.pump();

    expect(find.text('CampusPulse'), findsWidgets);
    expect(find.text('Events'), findsWidgets);
    expect(find.text('Clubs'), findsWidgets);
    expect(find.text('Workspace'), findsWidgets);

    controller.setTab(4);
    await tester.pump();
    expect(find.text('Role-Based Workspace'), findsOneWidget);
    expect(find.text('Club Lead'), findsOneWidget);
    expect(find.text('Council Admin'), findsOneWidget);
  });

  test('Theme helpers format dates, deadlines, and recruitment badges', () {
    expect(CampusTheme.recruitmentStyle('open').$1, equals('Open'));
    expect(CampusTheme.recruitmentStyle('auditions').$1, equals('Auditions'));
    expect(CampusTheme.roleLabel('club_lead'), equals('Club Lead'));
    expect(CampusTheme.formatDeadlineLabel(null), equals('Rolling basis'));
    expect(
      CampusTheme.formatDeadlineLabel(
        DateTime.now().toUtc().subtract(const Duration(hours: 2)),
      ),
      equals('Ended'),
    );
  });

  test('Share and Google Calendar link builders produce valid URLs', () {
    final event = CampusEvent(
      id: 1,
      clubId: 1,
      clubName: 'CodeCraft Society',
      title: 'Hack Night',
      description: 'Build with Serverpod',
      category: 'Tech',
      venue: 'Lab 204',
      startTime: DateTime.utc(2026, 12, 28, 17),
      endTime: DateTime.utc(2026, 12, 28, 20),
      capacity: 100,
      rsvpCount: 20,
      checkInCount: 5,
      checkInCode: 'CODE26',
      accentHex: '#4F46E5',
      createdByUserId: 1,
      isFeatured: true,
      createdAt: DateTime.utc(2026, 12, 27),
    );

    final calUrl = buildGoogleCalendarUrl(event);
    expect(calUrl, contains('calendar.google.com/calendar/render'));
    expect(calUrl, contains('CODE26'));

    final share = buildEventShareMessage(event);
    expect(share, contains('Hack Night'));
    expect(share, contains('CODE26'));
  });

  testWidgets('StatusPill displays label text', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatusPill(label: 'OPEN', color: CampusTheme.emerald),
        ),
      ),
    );
    expect(find.text('OPEN'), findsOneWidget);
  });
}
