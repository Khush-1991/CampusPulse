import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/seed_service.dart';

/// Events feed, 1-click RSVPs, fast QR check-ins, CSV export, and campus stats.
class EventEndpoint extends Endpoint {
  /// Lists campus events enriched with the caller's RSVP and check-in state.
  Future<List<EventDetail>> list(
    Session session, {
    String? token,
    String? category,
    int? clubId,
    String timeframe = 'all',
  }) async {
    await SeedService.ensureSeeded(session);
    final user = await AuthHelper.getOptionalUser(session, token);

    final events = await CampusEvent.db.find(
      session,
      orderBy: (t) => t.startTime,
    );

    final now = DateTime.now().toUtc();
    final todayStart = DateTime.utc(now.year, now.month, now.day);
    final todayEnd = todayStart.add(const Duration(days: 1));
    final weekEnd = todayStart.add(const Duration(days: 7));

    final cat = category?.trim() ?? '';
    final filtered = events.where((e) {
      if (clubId != null && e.clubId != clubId) return false;
      if (cat.isNotEmpty && cat != 'All' && e.category != cat) return false;
      if (timeframe == 'today') {
        return !e.startTime.isBefore(todayStart) &&
            e.startTime.isBefore(todayEnd);
      } else if (timeframe == 'week') {
        return !e.startTime.isBefore(todayStart) &&
            e.startTime.isBefore(weekEnd);
      }
      return true;
    }).toList();

    Set<int> rsvpedIds = {};
    Set<int> checkedInIds = {};
    if (user != null) {
      final rsvps = await EventRsvp.db.find(
        session,
        where: (t) => t.userId.equals(user.id!),
      );
      rsvpedIds = rsvps.map((r) => r.eventId).toSet();
      final attendance = await EventAttendance.db.find(
        session,
        where: (t) => t.userId.equals(user.id!),
      );
      checkedInIds = attendance.map((a) => a.eventId).toSet();
    }

    return filtered
        .map(
          (e) => EventDetail(
            event: e,
            hasRsvped: rsvpedIds.contains(e.id),
            hasCheckedIn: checkedInIds.contains(e.id),
          ),
        )
        .toList();
  }

  /// Creates a new campus event with an auto-generated unique check-in code.
  Future<CampusEvent> create(
    Session session,
    String token, {
    required int clubId,
    required String title,
    required String description,
    required String category,
    required String venue,
    required DateTime startTime,
    required DateTime endTime,
    int capacity = 100,
    String? registrationUrl,
  }) async {
    final user = await AuthHelper.requireClubAccess(session, token, clubId);
    final club = await Club.db.findById(session, clubId);
    if (club == null) {
      throw ApiException(message: 'Club not found.');
    }
    if (title.trim().length < 3) {
      throw ApiException(message: 'Event title must be at least 3 characters.');
    }
    if (venue.trim().isEmpty) {
      throw ApiException(message: 'Please provide an event venue.');
    }
    if (!endTime.isAfter(startTime)) {
      throw ApiException(message: 'End time must be after start time.');
    }

    var code = AuthHelper.generateCheckInCode(6);
    while (await CampusEvent.db.findFirstRow(
          session,
          where: (t) => t.checkInCode.equals(code),
        ) !=
        null) {
      code = AuthHelper.generateCheckInCode(6);
    }

    return CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: club.id!,
        clubName: club.name,
        title: title.trim(),
        description: description.trim().isEmpty
            ? 'Hosted by ${club.name}.'
            : description.trim(),
        category: category.trim().isEmpty ? club.category : category.trim(),
        venue: venue.trim(),
        startTime: startTime.toUtc(),
        endTime: endTime.toUtc(),
        capacity: capacity < 1 ? 50 : capacity,
        rsvpCount: 0,
        checkInCount: 0,
        checkInCode: code,
        accentHex: club.colorHex,
        registrationUrl: _nullIfEmpty(registrationUrl),
        createdByUserId: user.id!,
        isFeatured: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Toggles RSVP state for the signed-in user and updates the event count.
  Future<EventDetail> toggleRsvp(
    Session session,
    String token,
    int eventId,
  ) async {
    final user = await AuthHelper.requireUser(session, token);
    final event = await CampusEvent.db.findById(session, eventId);
    if (event == null) {
      throw ApiException(message: 'Event not found.');
    }

    final existing = await EventRsvp.db.findFirstRow(
      session,
      where: (t) => t.eventId.equals(eventId) & t.userId.equals(user.id!),
    );

    bool hasRsvped;
    int newCount;
    if (existing != null) {
      await EventRsvp.db.deleteRow(session, existing);
      hasRsvped = false;
      newCount = event.rsvpCount > 0 ? event.rsvpCount - 1 : 0;
    } else {
      await EventRsvp.db.insertRow(
        session,
        EventRsvp(
          eventId: eventId,
          userId: user.id!,
          userName: user.name,
          userEmail: user.email,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      hasRsvped = true;
      newCount = event.rsvpCount + 1;
    }

    final updated = await CampusEvent.db.updateRow(
      session,
      event.copyWith(rsvpCount: newCount),
    );
    final checkedIn = await EventAttendance.db.findFirstRow(
      session,
      where: (t) => t.eventId.equals(eventId) & t.userId.equals(user.id!),
    );
    return EventDetail(
      event: updated,
      hasRsvped: hasRsvped,
      hasCheckedIn: checkedIn != null,
    );
  }

  /// Performs fast 1-tap attendance check-in using a 6-character event code.
  Future<CheckInResult> checkIn(
    Session session,
    String token,
    String checkInCode,
  ) async {
    final user = await AuthHelper.requireUser(session, token);
    final normalized = checkInCode.trim().toUpperCase();
    if (normalized.isEmpty) {
      throw ApiException(message: 'Please enter a valid check-in code.');
    }

    final event = await CampusEvent.db.findFirstRow(
      session,
      where: (t) => t.checkInCode.equals(normalized),
    );
    if (event == null) {
      throw ApiException(
        message:
            'No event matches code "$normalized". Double-check and try again.',
      );
    }

    final existing = await EventAttendance.db.findFirstRow(
      session,
      where: (t) => t.eventId.equals(event.id!) & t.userId.equals(user.id!),
    );
    if (existing != null) {
      return CheckInResult(
        success: true,
        alreadyCheckedIn: true,
        message: 'Already checked in to ${event.title}.',
        event: event,
        attendance: existing,
      );
    }

    final attendance = await EventAttendance.db.insertRow(
      session,
      EventAttendance(
        eventId: event.id!,
        userId: user.id!,
        userName: user.name,
        userEmail: user.email,
        checkedInAt: DateTime.now().toUtc(),
      ),
    );
    final updated = await CampusEvent.db.updateRow(
      session,
      event.copyWith(checkInCount: event.checkInCount + 1),
    );
    return CheckInResult(
      success: true,
      alreadyCheckedIn: false,
      message: 'Checked in to ${event.title}!',
      event: updated,
      attendance: attendance,
    );
  }

  /// Lists checked-in attendees for an event (club lead or Council Admin only).
  Future<List<EventAttendance>> attendees(
    Session session,
    String token,
    int eventId,
  ) async {
    final event = await CampusEvent.db.findById(session, eventId);
    if (event == null) {
      throw ApiException(message: 'Event not found.');
    }
    await AuthHelper.requireClubAccess(session, token, event.clubId);
    return EventAttendance.db.find(
      session,
      where: (t) => t.eventId.equals(eventId),
      orderBy: (t) => t.checkedInAt.desc(),
    );
  }

  /// Exports event attendance as RFC-4180 CSV (club lead or Council Admin only).
  Future<String> exportAttendeesCsv(
    Session session,
    String token,
    int eventId,
  ) async {
    final rows = await attendees(session, token, eventId);
    final buffer = StringBuffer('Name,Email,Checked In At (UTC)\n');
    for (final row in rows) {
      buffer.writeln(
        '${_csvCell(row.userName)},${_csvCell(row.userEmail)},${_csvCell(row.checkedInAt.toIso8601String())}',
      );
    }
    return buffer.toString();
  }

  /// Lists events the signed-in user has RSVP'd to.
  Future<List<EventDetail>> myRsvps(Session session, String token) async {
    final user = await AuthHelper.requireUser(session, token);
    final rsvps = await EventRsvp.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
    final rsvpIds = rsvps.map((r) => r.eventId).toSet();
    if (rsvpIds.isEmpty) return [];

    final attendance = await EventAttendance.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
    final checkedIds = attendance.map((a) => a.eventId).toSet();
    final events = await CampusEvent.db.find(
      session,
      orderBy: (t) => t.startTime,
    );
    return events
        .where((e) => rsvpIds.contains(e.id))
        .map(
          (e) => EventDetail(
            event: e,
            hasRsvped: true,
            hasCheckedIn: checkedIds.contains(e.id),
          ),
        )
        .toList();
  }

  /// Lists events the signed-in user has verified attendance for.
  Future<List<CampusEvent>> myAttendance(Session session, String token) async {
    final user = await AuthHelper.requireUser(session, token);
    final attendance = await EventAttendance.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
    final ids = attendance.map((a) => a.eventId).toSet();
    if (ids.isEmpty) return [];
    final events = await CampusEvent.db.find(
      session,
      orderBy: (t) => t.startTime.desc(),
    );
    return events.where((e) => ids.contains(e.id)).toList();
  }

  /// Returns live aggregated campus statistics for the hero banner & admin view.
  Future<CampusStats> stats(Session session) async {
    await SeedService.ensureSeeded(session);
    final clubs = await Club.db.find(session);
    final events = await CampusEvent.db.find(session);
    final now = DateTime.now().toUtc();

    final approvedClubs = clubs.where((c) => c.approvalStatus == 'approved');
    final pendingClubs = clubs.where((c) => c.approvalStatus == 'pending');
    final openRecruitments = approvedClubs.where(
      (c) =>
          c.recruitmentStatus == 'open' ||
          c.recruitmentStatus == 'auditions' ||
          c.recruitmentStatus == 'interest_form',
    );
    final upcomingEvents = events.where((e) => e.endTime.isAfter(now));
    final totalRsvps = events.fold<int>(0, (sum, e) => sum + e.rsvpCount);
    final totalCheckIns = events.fold<int>(0, (sum, e) => sum + e.checkInCount);

    return CampusStats(
      totalClubs: approvedClubs.length,
      pendingClubs: pendingClubs.length,
      upcomingEvents: upcomingEvents.length,
      openRecruitments: openRecruitments.length,
      totalRsvps: totalRsvps,
      totalCheckIns: totalCheckIns,
    );
  }

  /// Deletes an event (club lead for own club or Council Admin).
  Future<bool> delete(Session session, String token, int eventId) async {
    final event = await CampusEvent.db.findById(session, eventId);
    if (event == null) {
      throw ApiException(message: 'Event not found.');
    }
    await AuthHelper.requireClubAccess(session, token, event.clubId);
    await EventRsvp.db.deleteWhere(
      session,
      where: (t) => t.eventId.equals(eventId),
    );
    await EventAttendance.db.deleteWhere(
      session,
      where: (t) => t.eventId.equals(eventId),
    );
    await CampusEvent.db.deleteRow(session, event);
    return true;
  }

  String _csvCell(String value) {
    final escaped = value.replaceAll('"', '""');
    return '"$escaped"';
  }

  String? _nullIfEmpty(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
