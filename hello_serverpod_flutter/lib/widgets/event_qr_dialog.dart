// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../client.dart';
import '../state/app_controller.dart';
import '../theme/campus_theme.dart';
import '../utils/web_helpers.dart';
import 'common_widgets.dart';

/// Displays a scannable QR code for fast check-in, share link, and (for
/// organizers) live attendee roster + 1-click CSV export.
Future<void> showEventQrDialog(
  BuildContext context, {
  required CampusEvent event,
  required AppController controller,
}) {
  return showDialog(
    context: context,
    builder: (_) => _EventQrDialog(event: event, controller: controller),
  );
}

class _EventQrDialog extends StatefulWidget {
  final CampusEvent event;
  final AppController controller;

  const _EventQrDialog({required this.event, required this.controller});

  @override
  State<_EventQrDialog> createState() => _EventQrDialogState();
}

class _EventQrDialogState extends State<_EventQrDialog> {
  List<EventAttendance>? _attendees;
  String? _error;
  bool _checkingIn = false;
  bool _exporting = false;

  bool get _canManage => widget.controller.canManageClub(widget.event.clubId);

  @override
  void initState() {
    super.initState();
    if (_canManage) _loadAttendees();
  }

  Future<void> _loadAttendees() async {
    final token = widget.controller.token;
    if (token == null) return;
    try {
      final rows = await client.event.attendees(token, widget.event.id!);
      if (mounted) setState(() => _attendees = rows);
    } catch (e) {
      if (mounted) setState(() => _error = widget.controller.formatError(e));
    }
  }

  Future<void> _quickCheckIn() async {
    if (!widget.controller.isSignedIn) {
      final ok = await showAuthDialog(
        context,
        widget.controller,
        reason: 'Sign in to check in to ${widget.event.title}.',
      );
      if (!ok || !mounted) return;
    }
    setState(() {
      _checkingIn = true;
      _error = null;
    });
    try {
      final res = await widget.controller.checkInWithCode(
        widget.event.checkInCode,
      );
      if (!mounted) return;
      showCampusSnack(context, res.message);
      if (_canManage) await _loadAttendees();
    } catch (e) {
      if (mounted) setState(() => _error = widget.controller.formatError(e));
    } finally {
      if (mounted) setState(() => _checkingIn = false);
    }
  }

  Future<void> _exportCsv() async {
    final token = widget.controller.token;
    if (token == null) return;
    setState(() => _exporting = true);
    try {
      final csv = await client.event.exportAttendeesCsv(
        token,
        widget.event.id!,
      );
      if (!mounted) return;
      await copyToClipboard(context, csv, 'Attendance CSV');
    } catch (e) {
      if (mounted) setState(() => _error = widget.controller.formatError(e));
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deepLink = buildCheckInDeepLink(widget.event.checkInCode);

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.event.title,
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${widget.event.clubName} · ${widget.event.venue}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: CampusTheme.lightBorder),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: QrImageView(
                    data: deepLink,
                    version: QrVersions.auto,
                    size: 185,
                    backgroundColor: Colors.white,
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: Color(0xFF0F172A),
                    ),
                    dataModuleStyle: const QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: CampusTheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    widget.event.checkInCode,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 4,
                      color: CampusTheme.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              if (_error != null) ErrorBanner(message: _error!),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _checkingIn ? null : _quickCheckIn,
                      icon: const Icon(
                        Icons.check_circle_outline_rounded,
                        size: 18,
                      ),
                      label: Text(
                        _checkingIn ? 'Checking in...' : '1-Tap Check-in',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.outlined(
                    tooltip: 'Copy check-in link',
                    onPressed: () =>
                        copyToClipboard(context, deepLink, 'Check-in link'),
                    icon: const Icon(Icons.link_rounded),
                  ),
                ],
              ),
              if (_canManage) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(),
                ),
                Row(
                  children: [
                    Text(
                      'Checked-in Attendees (${_attendees?.length ?? widget.event.checkInCount})',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: _exporting ? null : _exportCsv,
                      icon: const Icon(Icons.download_rounded, size: 17),
                      label: Text(_exporting ? 'Exporting...' : 'Copy CSV'),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                if (_attendees == null)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                else if (_attendees!.isEmpty)
                  Text(
                    'No attendees checked in yet. Share this QR at the door!',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 160),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: _attendees!.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (_, i) {
                        final row = _attendees![i];
                        return ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.verified_user_rounded,
                            color: CampusTheme.emerald,
                            size: 18,
                          ),
                          title: Text(row.userName),
                          subtitle: Text(row.userEmail),
                        );
                      },
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
