// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../state/app_controller.dart';
import '../theme/campus_theme.dart';
import '../utils/web_helpers.dart';
import 'common_widgets.dart';
import 'event_qr_dialog.dart';

class EventCard extends StatelessWidget {
  final EventDetail detail;
  final AppController controller;
  final bool compact;

  const EventCard({
    super.key,
    required this.detail,
    required this.controller,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final event = detail.event;
    final theme = Theme.of(context);
    final accent = CampusTheme.parseHex(event.accentHex);
    final fillRatio = event.capacity > 0
        ? (event.rsvpCount / event.capacity).clamp(0.0, 1.0)
        : 0.0;
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Poster Header Strip
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  accent,
                  Color.lerp(accent, const Color(0xFF0F172A), 0.35)!,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    CampusTheme.formatMonthDay(event.startTime),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                      height: 1.15,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              event.category.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          if (event.isFeatured)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade400,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Text(
                                'FEATURED',
                                style: TextStyle(
                                  color: Color(0xFF0F172A),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        event.clubName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Copy WhatsApp invite',
                  onPressed: () => copyToClipboard(
                    context,
                    buildEventShareMessage(event),
                    'WhatsApp invite',
                  ),
                  icon: const Icon(
                    Icons.share_rounded,
                    color: Colors.white,
                    size: 19,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.16),
                    minimumSize: const Size(34, 34),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),

          // Body Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    event.description,
                    maxLines: compact ? 2 : 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        size: 15,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${CampusTheme.formatShortDate(event.startTime)} · ${CampusTheme.formatTimeRange(event.startTime, event.endTime)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          event.venue,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        '${event.rsvpCount}/${event.capacity} going',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      if (detail.hasCheckedIn)
                        const StatusPill(
                          label: 'Checked in',
                          color: CampusTheme.emerald,
                          icon: Icons.verified_rounded,
                        )
                      else
                        Text(
                          'Code: ${event.checkInCode}',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: fillRatio,
                      minHeight: 5,
                      backgroundColor: isDark
                          ? Colors.white.withValues(alpha: 0.08)
                          : const Color(0xFFE5E7EB),
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: detail.hasRsvped
                            ? OutlinedButton.icon(
                                onPressed: () => _handleRsvp(context),
                                icon: const Icon(
                                  Icons.check_circle_rounded,
                                  size: 17,
                                ),
                                label: const Text('Going'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: CampusTheme.emerald,
                                  side: const BorderSide(
                                    color: CampusTheme.emerald,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              )
                            : FilledButton.icon(
                                onPressed: () => _handleRsvp(context),
                                icon: const Icon(
                                  Icons.event_available_rounded,
                                  size: 17,
                                ),
                                label: const Text('1-Click RSVP'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: accent,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.outlined(
                        tooltip: 'QR Check-in / Attendees',
                        onPressed: () => showEventQrDialog(
                          context,
                          event: event,
                          controller: controller,
                        ),
                        icon: const Icon(Icons.qr_code_2_rounded, size: 19),
                      ),
                      const SizedBox(width: 6),
                      IconButton.outlined(
                        tooltip: 'Add to Google Calendar',
                        onPressed: () => openExternalUrl(
                          context,
                          buildGoogleCalendarUrl(event),
                        ),
                        icon: const Icon(
                          Icons.calendar_month_rounded,
                          size: 19,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleRsvp(BuildContext context) async {
    if (!controller.isSignedIn) {
      final signedIn = await showAuthDialog(
        context,
        controller,
        reason: 'Sign in with 1 click to RSVP and save events.',
      );
      if (!signedIn || !context.mounted) return;
    }
    try {
      final updated = await controller.toggleRsvp(detail.event.id!);
      if (context.mounted) {
        showCampusSnack(
          context,
          updated.hasRsvped
              ? 'RSVP confirmed for ${updated.event.title}!'
              : 'RSVP removed for ${updated.event.title}.',
        );
      }
    } catch (e) {
      if (context.mounted) {
        showCampusSnack(context, controller.formatError(e), isError: true);
      }
    }
  }
}
