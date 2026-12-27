// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../state/app_controller.dart';
import '../theme/campus_theme.dart';
import '../utils/web_helpers.dart';
import 'common_widgets.dart';
import 'event_qr_dialog.dart';

/// Opens the rich detail modal for a club (socials, recruitment, events, and
/// private senior-to-junior handoff space for authorized leads/admins).
Future<void> showClubDetailDialog(
  BuildContext context, {
  required Club club,
  required AppController controller,
}) {
  return showDialog(
    context: context,
    builder: (_) => _ClubDetailDialog(club: club, controller: controller),
  );
}

class _ClubDetailDialog extends StatefulWidget {
  final Club club;
  final AppController controller;

  const _ClubDetailDialog({required this.club, required this.controller});

  @override
  State<_ClubDetailDialog> createState() => _ClubDetailDialogState();
}

class _ClubDetailDialogState extends State<_ClubDetailDialog> {
  List<HandoffItem>? _handoff;
  String? _handoffError;

  bool get _canManage => widget.controller.canManageClub(widget.club.id!);

  @override
  void initState() {
    super.initState();
    if (_canManage) _loadHandoff();
  }

  Future<void> _loadHandoff() async {
    final token = widget.controller.token;
    if (token == null) return;
    try {
      final items = await client.handoff.list(token, widget.club.id!);
      if (mounted) setState(() => _handoff = items);
    } catch (e) {
      if (mounted) {
        setState(() => _handoffError = widget.controller.formatError(e));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final club = widget.club;
    final theme = Theme.of(context);
    final rec = CampusTheme.recruitmentStyle(club.recruitmentStatus);
    final isBookmarked = widget.controller.bookmarkedClubIds.contains(club.id);
    final clubEvents = widget.controller.events
        .where((e) => e.event.clubId == club.id)
        .toList();

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620, maxHeight: 720),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClubIconBadge(
                    iconName: club.iconName,
                    colorHex: club.colorHex,
                    size: 56,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            StatusPill(
                              label: club.category,
                              color: CampusTheme.parseHex(club.colorHex),
                            ),
                            StatusPill(label: rec.$1, color: rec.$2),
                            if (club.approvalStatus == 'pending')
                              const StatusPill(
                                label: 'Pending Approval',
                                color: CampusTheme.amber,
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(club.name, style: theme.textTheme.headlineSmall),
                        const SizedBox(height: 2),
                        Text(
                          '${club.memberCount} members · Lead: ${club.leadName}',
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
              const SizedBox(height: 16),
              Text(
                club.description,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 16),

              // Socials & Share
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.tonalIcon(
                    onPressed: () async {
                      if (!widget.controller.isSignedIn) {
                        final ok = await showAuthDialog(
                          context,
                          widget.controller,
                        );
                        if (!ok || !context.mounted) return;
                      }
                      final saved = await widget.controller.toggleBookmark(
                        club.id!,
                      );
                      if (context.mounted) {
                        setState(() {});
                        showCampusSnack(
                          context,
                          saved
                              ? 'Bookmarked ${club.name}'
                              : 'Removed bookmark',
                        );
                      }
                    },
                    icon: Icon(
                      isBookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 18,
                    ),
                    label: Text(isBookmarked ? 'Following' : 'Follow Club'),
                  ),
                  if (club.whatsappUrl != null)
                    OutlinedButton.icon(
                      onPressed: () =>
                          openExternalUrl(context, club.whatsappUrl!),
                      icon: const Icon(
                        Icons.chat_rounded,
                        size: 17,
                        color: CampusTheme.emerald,
                      ),
                      label: const Text('WhatsApp'),
                    ),
                  if (club.instagramHandle != null)
                    OutlinedButton.icon(
                      onPressed: () => openExternalUrl(
                        context,
                        'https://instagram.com/${club.instagramHandle!.replaceAll('@', '')}',
                      ),
                      icon: const Icon(
                        Icons.camera_alt_outlined,
                        size: 17,
                        color: CampusTheme.coral,
                      ),
                      label: Text(club.instagramHandle!),
                    ),
                  if (club.discordUrl != null)
                    OutlinedButton.icon(
                      onPressed: () =>
                          openExternalUrl(context, club.discordUrl!),
                      icon: const Icon(
                        Icons.forum_outlined,
                        size: 17,
                        color: CampusTheme.primary,
                      ),
                      label: const Text('Discord'),
                    ),
                  OutlinedButton.icon(
                    onPressed: () => copyToClipboard(
                      context,
                      buildClubShareMessage(club),
                      'Club share card',
                    ),
                    icon: const Icon(Icons.share_rounded, size: 17),
                    label: const Text('Share'),
                  ),
                ],
              ),

              const SizedBox(height: 18),
              // Recruitment Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: rec.$2.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: rec.$2.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.how_to_reg_rounded, color: rec.$2, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Recruitment: ${rec.$1}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: rec.$2,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          CampusTheme.formatDeadlineLabel(
                            club.recruitmentDeadline,
                          ),
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    if (club.recruitmentRoles != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Roles: ${club.recruitmentRoles}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    if (club.recruitmentNotes != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        club.recruitmentNotes!,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                    if (club.recruitmentUrl != null &&
                        club.recruitmentStatus != 'closed') ...[
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: () =>
                            openExternalUrl(context, club.recruitmentUrl!),
                        icon: const Icon(Icons.open_in_new_rounded, size: 16),
                        label: const Text('Apply / Submit Interest'),
                        style: FilledButton.styleFrom(backgroundColor: rec.$2),
                      ),
                    ],
                  ],
                ),
              ),

              if (clubEvents.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text('Upcoming Events', style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                ...clubEvents.map(
                  (d) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.event_rounded,
                      color: CampusTheme.primary,
                    ),
                    title: Text(d.event.title),
                    subtitle: Text(
                      '${CampusTheme.formatShortDate(d.event.startTime)} · ${d.event.venue}',
                    ),
                    trailing: TextButton(
                      onPressed: () => showEventQrDialog(
                        context,
                        event: d.event,
                        controller: widget.controller,
                      ),
                      child: const Text('QR'),
                    ),
                  ),
                ),
              ],

              if (_canManage) ...[
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.folder_shared_rounded,
                      color: CampusTheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Senior-to-Junior Handoff Vault',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_handoffError != null)
                  ErrorBanner(message: _handoffError!)
                else if (_handoff == null)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                else if (_handoff!.isEmpty)
                  Text(
                    'No handoff notes yet. Add rosters & past reports from the Workspace tab.',
                    style: theme.textTheme.bodySmall,
                  )
                else
                  ..._handoff!.map(
                    (item) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: theme.brightness == Brightness.dark
                              ? CampusTheme.darkBorder
                              : CampusTheme.lightBorder,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              StatusPill(
                                label: item.itemType
                                    .replaceAll('_', ' ')
                                    .toUpperCase(),
                                color: CampusTheme.secondary,
                              ),
                              const Spacer(),
                              Text(
                                item.academicYear,
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(item.title, style: theme.textTheme.titleSmall),
                          if (item.content.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              item.content,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ],
                      ),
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
