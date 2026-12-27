// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/campus_theme.dart';

/// Opens an external HTTP/HTTPS link safely.
Future<void> openExternalUrl(BuildContext context, String rawUrl) async {
  final trimmed = rawUrl.trim();
  if (trimmed.isEmpty) return;
  final uri = Uri.tryParse(trimmed);
  if (uri == null) {
    showCampusSnack(context, 'Invalid link URL.', isError: true);
    return;
  }
  final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!launched && context.mounted) {
    await copyToClipboard(context, trimmed, 'Link');
  }
}

/// Builds a 1-click Google Calendar event link.
String buildGoogleCalendarUrl(CampusEvent event) {
  String gCalTime(DateTime utc) {
    final d = utc.toUtc();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}${two(d.month)}${two(d.day)}T${two(d.hour)}${two(d.minute)}${two(d.second)}Z';
  }

  return Uri.https('calendar.google.com', '/calendar/render', {
    'action': 'TEMPLATE',
    'text': '${event.title} (${event.clubName})',
    'dates': '${gCalTime(event.startTime)}/${gCalTime(event.endTime)}',
    'details': '${event.description}\n\nCheck-in Code: ${event.checkInCode}',
    'location': event.venue,
  }).toString();
}

String _safeOrigin() {
  final scheme = Uri.base.scheme;
  if (scheme == 'http' || scheme == 'https') {
    return Uri.base.origin;
  }
  return 'http://localhost:8082';
}

/// Generates a clean share message formatted for WhatsApp / Discord groups.
String buildEventShareMessage(CampusEvent event) {
  final date = CampusTheme.formatShortDate(event.startTime);
  final time = CampusTheme.formatTimeRange(event.startTime, event.endTime);
  return '🎉 *${event.title}*\n'
      '🏛 Hosted by ${event.clubName}\n'
      '📅 $date · $time\n'
      '📍 ${event.venue}\n'
      '🔑 Quick Check-in Code: *${event.checkInCode}*\n\n'
      '${event.description}\n\n'
      'RSVP on CampusPulse! ${_safeOrigin()}/?checkin=${event.checkInCode}';
}

/// Generates a clean share message for a club page.
String buildClubShareMessage(Club club) {
  final rec = CampusTheme.recruitmentStyle(club.recruitmentStatus).$1;
  final socials = [
    if (club.instagramHandle != null) 'IG: ${club.instagramHandle}',
    if (club.whatsappUrl != null) 'WhatsApp: ${club.whatsappUrl}',
    if (club.discordUrl != null) 'Discord: ${club.discordUrl}',
  ].join('\n');
  return '✨ *${club.name}* (${club.category})\n'
      '${club.tagline}\n'
      'Recruitment: $rec\n'
      '${socials.isEmpty ? '' : '$socials\n'}'
      'Explore on CampusPulse: ${_safeOrigin()}';
}

/// Builds a shareable check-in deep link URL.
String buildCheckInDeepLink(String code) {
  return '${_safeOrigin()}/?checkin=${code.toUpperCase()}';
}

Future<void> copyToClipboard(
  BuildContext context,
  String text,
  String label,
) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (context.mounted) {
    showCampusSnack(context, '$label copied to clipboard!');
  }
}

void showCampusSnack(
  BuildContext context,
  String message, {
  bool isError = false,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? CampusTheme.coral : const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
}
