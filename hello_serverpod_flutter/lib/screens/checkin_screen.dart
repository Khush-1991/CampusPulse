// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../state/app_controller.dart';
import '../theme/campus_theme.dart';
import '../utils/web_helpers.dart';
import '../widgets/common_widgets.dart';
import '../widgets/event_qr_dialog.dart';

class CheckInScreen extends StatefulWidget {
  final AppController controller;

  const CheckInScreen({super.key, required this.controller});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _codeCtrl = TextEditingController();
  bool _submitting = false;
  CheckInResult? _lastResult;
  String? _error;

  @override
  void initState() {
    super.initState();
    _syncPendingCode();
  }

  @override
  void didUpdateWidget(covariant CheckInScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncPendingCode();
  }

  void _syncPendingCode() {
    final pending = widget.controller.pendingCheckInCode;
    if (pending != null && pending.isNotEmpty) {
      _codeCtrl.text = pending;
      widget.controller.clearPendingCheckInCode();
    }
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit([String? overrideCode]) async {
    final code = (overrideCode ?? _codeCtrl.text).trim().toUpperCase();
    if (code.isEmpty) {
      setState(() => _error = 'Enter a 6-character event code (e.g., CODE26).');
      return;
    }
    _codeCtrl.text = code;
    if (!widget.controller.isSignedIn) {
      final ok = await showAuthDialog(
        context,
        widget.controller,
        reason: 'Sign in with 1 click to mark your verified attendance.',
      );
      if (!ok || !mounted) return;
    }

    setState(() {
      _submitting = true;
      _error = null;
      _lastResult = null;
    });
    try {
      final res = await widget.controller.checkInWithCode(code);
      if (!mounted) return;
      setState(() => _lastResult = res);
      showCampusSnack(context, res.message);
    } catch (e) {
      if (mounted) setState(() => _error = widget.controller.formatError(e));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final theme = Theme.of(context);

    return RefreshIndicator(
      onRefresh: c.refreshAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text('Fast QR Check-in', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'No clunky login loops or paper sheets. Enter the 6-character code or scan an organizer QR.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: CampusTheme.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.qr_code_scanner_rounded,
                          color: CampusTheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '1-Tap Attendance',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              c.isSignedIn
                                  ? 'Checking in as ${c.user!.name} (${c.user!.email})'
                                  : 'You will be prompted to sign in when checking in.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (_error != null) ErrorBanner(message: _error!),
                  if (_lastResult != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: CampusTheme.emerald.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: CampusTheme.emerald.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.verified_rounded,
                            color: CampusTheme.emerald,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _lastResult!.message,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${_lastResult!.event.clubName} · ${_lastResult!.event.venue} · Total checked in: ${_lastResult!.event.checkInCount}',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _codeCtrl,
                          textCapitalization: TextCapitalization.characters,
                          onSubmitted: (_) => _submitting ? null : _submit(),
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 3,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'CODE26',
                            labelText: 'Check-in Code',
                            prefixIcon: Icon(Icons.pin_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        onPressed: _submitting ? null : _submit,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: _submitting
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.check_rounded),
                        label: const Text('Check In'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
          Text(
            'Live Event QR Codes & Codes',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Tap any event below to open its scannable QR code, check in, or export attendance CSV (Club Leads / Admins).',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),

          if (c.events.isEmpty)
            const EmptyStateCard(
              icon: Icons.qr_code_2_rounded,
              title: 'No events scheduled yet',
              message:
                  'Once clubs post events, their QR codes will appear here.',
            )
          else
            ...c.events.map((d) {
              final e = d.event;
              final accent = CampusTheme.parseHex(e.accentHex);
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.qr_code_2_rounded, color: accent),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14.5,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${e.clubName} · ${e.checkInCount} checked in · Code: ${e.checkInCode}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (d.hasCheckedIn)
                            const StatusPill(
                              label: 'Verified',
                              color: CampusTheme.emerald,
                              icon: Icons.verified_rounded,
                            )
                          else
                            FilledButton.tonal(
                              onPressed: () => _submit(e.checkInCode),
                              child: const Text('Tap Check-in'),
                            ),
                          OutlinedButton.icon(
                            onPressed: () => showEventQrDialog(
                              context,
                              event: e,
                              controller: c,
                            ),
                            icon: const Icon(Icons.qr_code_rounded, size: 16),
                            label: const Text('QR / CSV'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
