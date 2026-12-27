// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../state/app_controller.dart';
import '../theme/campus_theme.dart';
import '../utils/web_helpers.dart';
import '../widgets/club_detail_sheet.dart';
import '../widgets/common_widgets.dart';
import '../widgets/event_qr_dialog.dart';

class WorkspaceScreen extends StatefulWidget {
  final AppController controller;

  const WorkspaceScreen({super.key, required this.controller});

  @override
  State<WorkspaceScreen> createState() => _WorkspaceScreenState();
}

class _WorkspaceScreenState extends State<WorkspaceScreen> {
  int? _selectedClubId;
  List<HandoffItem> _handoffItems = [];
  bool _loadingHandoff = false;
  String? _handoffError;

  @override
  void initState() {
    super.initState();
    _syncSelectedClub();
  }

  @override
  void didUpdateWidget(covariant WorkspaceScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncSelectedClub();
  }

  void _syncSelectedClub() {
    final c = widget.controller;
    if (!c.isClubLead) return;
    final available = c.isAdmin
        ? c.allClubsAdmin
        : c.clubs.where((x) => x.id == c.user?.managedClubId).toList();
    if (available.isEmpty) return;
    if (_selectedClubId == null ||
        !available.any((x) => x.id == _selectedClubId)) {
      _selectedClubId = c.user?.managedClubId ?? available.first.id;
      _loadHandoff();
    }
  }

  Future<void> _loadHandoff() async {
    final token = widget.controller.token;
    final clubId = _selectedClubId;
    if (token == null || clubId == null) return;
    setState(() {
      _loadingHandoff = true;
      _handoffError = null;
    });
    try {
      final items = await client.handoff.list(token, clubId);
      if (mounted) setState(() => _handoffItems = items);
    } catch (e) {
      if (mounted) {
        setState(() => _handoffError = widget.controller.formatError(e));
      }
    } finally {
      if (mounted) setState(() => _loadingHandoff = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final theme = Theme.of(context);

    if (!c.isSignedIn) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 740),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  CampusTheme.primary,
                                  CampusTheme.secondary,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.dashboard_customize_rounded,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Role-Based Workspace',
                                  style: theme.textTheme.headlineSmall,
                                ),
                                Text(
                                  'Pick a demo role or sign in with your college email to explore tailored tools.',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      LayoutBuilder(
                        builder: (_, constraints) {
                          final cols = constraints.maxWidth >= 600 ? 3 : 1;
                          final w =
                              (constraints.maxWidth - 12 * (cols - 1)) / cols;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              SizedBox(
                                width: w,
                                child: _DemoRoleCard(
                                  title: 'Student',
                                  subtitle:
                                      'My RSVPs, saved clubs & verified attendance record.',
                                  icon: Icons.school_rounded,
                                  color: CampusTheme.sky,
                                  busy: c.isAuthBusy,
                                  onTap: () => c.demoSignIn('student'),
                                ),
                              ),
                              SizedBox(
                                width: w,
                                child: _DemoRoleCard(
                                  title: 'Club Lead',
                                  subtitle:
                                      'Post events, edit recruitment, export CSV & manage Handoff Vault.',
                                  icon: Icons.badge_rounded,
                                  color: CampusTheme.primary,
                                  busy: c.isAuthBusy,
                                  onTap: () => c.demoSignIn('club_lead'),
                                ),
                              ),
                              SizedBox(
                                width: w,
                                child: _DemoRoleCard(
                                  title: 'Council Admin',
                                  subtitle:
                                      'Approve pending clubs, feature events & oversee campus stats.',
                                  icon: Icons.admin_panel_settings_rounded,
                                  color: CampusTheme.coral,
                                  busy: c.isAuthBusy,
                                  onTap: () => c.demoSignIn('admin'),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      FilledButton.tonalIcon(
                        onPressed: () => showAuthDialog(context, c),
                        icon: const Icon(Icons.login_rounded, size: 18),
                        label: const Text('Sign In / Create College Account'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    final user = c.user!;
    final roleColor = switch (user.role) {
      'admin' => CampusTheme.coral,
      'club_lead' => CampusTheme.primary,
      _ => CampusTheme.sky,
    };

    final manageableClubs = c.isAdmin
        ? c.allClubsAdmin
        : c.clubs.where((x) => x.id == user.managedClubId).toList();
    final selectedClub = manageableClubs.isEmpty
        ? null
        : manageableClubs.firstWhere(
            (x) => x.id == _selectedClubId,
            orElse: () => manageableClubs.first,
          );
    final pendingClubs = c.allClubsAdmin
        .where((x) => x.approvalStatus == 'pending')
        .toList();

    return RefreshIndicator(
      onRefresh: () async {
        await c.refreshAll();
        if (c.isClubLead) await _loadHandoff();
      },
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          // Profile Header
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (_, constraints) {
                  final wide = constraints.maxWidth >= 560;
                  final profileInfo = Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: roleColor.withValues(alpha: 0.14),
                        child: Text(
                          user.name.isNotEmpty
                              ? user.name[0].toUpperCase()
                              : '?',
                          style: TextStyle(
                            color: roleColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  user.name,
                                  style: theme.textTheme.titleLarge,
                                ),
                                StatusPill(
                                  label: CampusTheme.roleLabel(user.role),
                                  color: roleColor,
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${user.email} · ${user.department} \'${user.graduationYear % 100}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                  final actions = Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => showAuthDialog(
                          context,
                          c,
                          reason: 'Switch account or demo role.',
                        ),
                        icon: const Icon(
                          Icons.switch_account_rounded,
                          size: 17,
                        ),
                        label: const Text('Switch Role'),
                      ),
                      TextButton.icon(
                        onPressed: c.logout,
                        icon: const Icon(Icons.logout_rounded, size: 17),
                        label: const Text('Sign out'),
                      ),
                    ],
                  );
                  if (wide) {
                    return Row(
                      children: [
                        Expanded(child: profileInfo),
                        const SizedBox(width: 12),
                        actions,
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      profileInfo,
                      const SizedBox(height: 12),
                      actions,
                    ],
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Council Admin Section
          if (c.isAdmin) ...[
            Text('Clubs Council Overview', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            if (c.stats != null)
              LayoutBuilder(
                builder: (_, constraints) {
                  final cols = constraints.maxWidth >= 780 ? 4 : 2;
                  final w = (constraints.maxWidth - 12 * (cols - 1)) / cols;
                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: w,
                        child: MetricCard(
                          label: 'Approved Clubs',
                          value: '${c.stats!.totalClubs}',
                          icon: Icons.verified_rounded,
                          color: CampusTheme.emerald,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: MetricCard(
                          label: 'Pending Approval',
                          value: '${c.stats!.pendingClubs}',
                          icon: Icons.hourglass_top_rounded,
                          color: CampusTheme.amber,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: MetricCard(
                          label: 'Total Check-ins',
                          value: '${c.stats!.totalCheckIns}',
                          icon: Icons.qr_code_2_rounded,
                          color: CampusTheme.primary,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: MetricCard(
                          label: 'Total RSVPs',
                          value: '${c.stats!.totalRsvps}',
                          icon: Icons.event_available_rounded,
                          color: CampusTheme.coral,
                        ),
                      ),
                    ],
                  );
                },
              ),
            const SizedBox(height: 16),
            Text(
              'Pending Club Approvals (${pendingClubs.length})',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (pendingClubs.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'All submitted clubs have been reviewed!',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              )
            else
              ...pendingClubs.map(
                (club) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClubIconBadge(
                              iconName: club.iconName,
                              colorHex: club.colorHex,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    club.name,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  Text(
                                    '${club.category} · Lead: ${club.leadName} (${club.leadEmail})',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    club.tagline,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton(
                              onPressed: () =>
                                  _setApproval(club.id!, 'rejected', false),
                              child: const Text('Reject'),
                            ),
                            FilledButton(
                              onPressed: () =>
                                  _setApproval(club.id!, 'approved', true),
                              style: FilledButton.styleFrom(
                                backgroundColor: CampusTheme.emerald,
                              ),
                              child: const Text('Approve'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 22),
          ],

          // Club Lead / Admin Management Section
          if (c.isClubLead && selectedClub != null) ...[
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Text(
                  'Club Operations & Handoff Vault',
                  style: theme.textTheme.titleLarge,
                ),
                if (manageableClubs.length > 1)
                  DropdownButton<int>(
                    value: selectedClub.id,
                    items: manageableClubs
                        .map(
                          (club) => DropdownMenuItem(
                            value: club.id,
                            child: Text(club.name),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      setState(() => _selectedClubId = v);
                      _loadHandoff();
                    },
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClubIconBadge(
                          iconName: selectedClub.iconName,
                          colorHex: selectedClub.colorHex,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedClub.name,
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                'Recruitment: ${CampusTheme.recruitmentStyle(selectedClub.recruitmentStatus).$1} · ${selectedClub.memberCount} members',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          onPressed: () => _openCreateEventDialog(selectedClub),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('Post Event + QR'),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () => _openRecruitmentDialog(selectedClub),
                          icon: const Icon(Icons.how_to_reg_rounded, size: 18),
                          label: const Text('Update Recruitment'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => _openHandoffDialog(selectedClub),
                          icon: const Icon(Icons.note_add_outlined, size: 18),
                          label: const Text('Add Handoff Doc'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => showClubDetailDialog(
                            context,
                            club: selectedClub,
                            controller: c,
                          ),
                          icon: const Icon(Icons.visibility_outlined, size: 18),
                          label: const Text('Preview Club Page'),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Divider(),
                    ),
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
                        const Spacer(),
                        IconButton(
                          tooltip: 'Refresh vault',
                          onPressed: _loadHandoff,
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                        ),
                      ],
                    ),
                    Text(
                      'Private to club leads & Council Admins — preserves rosters, past event reports, templates, and handover checklists when seniors graduate.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (_handoffError != null)
                      ErrorBanner(
                        message: _handoffError!,
                        onRetry: _loadHandoff,
                      )
                    else if (_loadingHandoff)
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    else if (_handoffItems.isEmpty)
                      Text(
                        'Vault is empty. Click "Add Handoff Doc" to store your first roster, report, or handover note.',
                        style: theme.textTheme.bodySmall,
                      )
                    else
                      ..._handoffItems.map(
                        (item) => Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: theme.brightness == Brightness.dark
                                  ? CampusTheme.darkBorder
                                  : CampusTheme.lightBorder,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Checkbox(
                                value: item.isCompleted,
                                onChanged: (_) => _toggleHandoff(item.id!),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 8,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        StatusPill(
                                          label: item.itemType
                                              .replaceAll('_', ' ')
                                              .toUpperCase(),
                                          color: CampusTheme.secondary,
                                        ),
                                        Text(
                                          item.academicYear,
                                          style: theme.textTheme.labelSmall,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      item.title,
                                      style: theme.textTheme.titleSmall
                                          ?.copyWith(
                                            decoration: item.isCompleted
                                                ? TextDecoration.lineThrough
                                                : null,
                                          ),
                                    ),
                                    if (item.content.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        item.content,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                              height: 1.4,
                                            ),
                                      ),
                                    ],
                                    if (item.externalUrl != null) ...[
                                      const SizedBox(height: 6),
                                      InkWell(
                                        onTap: () => openExternalUrl(
                                          context,
                                          item.externalUrl!,
                                        ),
                                        child: Text(
                                          item.externalUrl!,
                                          style: const TextStyle(
                                            color: CampusTheme.primary,
                                            fontSize: 12,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Delete item',
                                onPressed: () => _deleteHandoff(item.id!),
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
          ],

          // Personal Activity Record (all signed-in users)
          Text(
            'My RSVPs (${c.myRsvps.length})',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (c.myRsvps.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  'You haven\'t RSVP\'d to any events yet. Browse the Events tab to reserve your spot in 1 click!',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            )
          else
            ...c.myRsvps.map(
              (d) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(
                    Icons.event_available_rounded,
                    color: CampusTheme.primary,
                  ),
                  title: Text(
                    d.event.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${d.event.clubName} · ${CampusTheme.formatShortDate(d.event.startTime)} · ${d.event.venue}',
                  ),
                  trailing: d.hasCheckedIn
                      ? const StatusPill(
                          label: 'Attended',
                          color: CampusTheme.emerald,
                          icon: Icons.verified_rounded,
                        )
                      : TextButton(
                          onPressed: () => showEventQrDialog(
                            context,
                            event: d.event,
                            controller: c,
                          ),
                          child: const Text('Check-in QR'),
                        ),
                ),
              ),
            ),

          const SizedBox(height: 18),
          Text(
            'Verified Attendance Record (${c.myAttendance.length})',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (c.myAttendance.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  'Your verified co-curricular attendance will appear here after scanning an event QR code.',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            )
          else
            ...c.myAttendance.map(
              (e) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(
                    Icons.verified_rounded,
                    color: CampusTheme.emerald,
                  ),
                  title: Text(
                    e.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${e.clubName} · ${CampusTheme.formatShortDate(e.startTime)}',
                  ),
                  trailing: const StatusPill(
                    label: 'Verified',
                    color: CampusTheme.emerald,
                  ),
                ),
              ),
            ),

          const SizedBox(height: 18),
          Text(
            'Followed Clubs (${c.bookmarkedClubIds.length})',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: c.clubs
                .where((club) => c.bookmarkedClubIds.contains(club.id))
                .map(
                  (club) => ActionChip(
                    avatar: const Icon(
                      Icons.bookmark_rounded,
                      size: 16,
                      color: CampusTheme.primary,
                    ),
                    label: Text(club.name),
                    onPressed: () => showClubDetailDialog(
                      context,
                      club: club,
                      controller: c,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Future<void> _setApproval(int clubId, String status, bool featured) async {
    try {
      await client.club.setApproval(
        widget.controller.token!,
        clubId: clubId,
        approvalStatus: status,
        isFeatured: featured,
      );
      await widget.controller.refreshAll();
      if (mounted) {
        showCampusSnack(
          context,
          status == 'approved'
              ? 'Club approved & published!'
              : 'Club rejected.',
        );
      }
    } catch (e) {
      if (mounted) {
        showCampusSnack(
          context,
          widget.controller.formatError(e),
          isError: true,
        );
      }
    }
  }

  Future<void> _toggleHandoff(int itemId) async {
    try {
      await client.handoff.toggleComplete(widget.controller.token!, itemId);
      await _loadHandoff();
    } catch (e) {
      if (mounted) {
        showCampusSnack(
          context,
          widget.controller.formatError(e),
          isError: true,
        );
      }
    }
  }

  Future<void> _deleteHandoff(int itemId) async {
    try {
      await client.handoff.delete(widget.controller.token!, itemId);
      await _loadHandoff();
      if (mounted) showCampusSnack(context, 'Handoff item deleted.');
    } catch (e) {
      if (mounted) {
        showCampusSnack(
          context,
          widget.controller.formatError(e),
          isError: true,
        );
      }
    }
  }

  Future<void> _openCreateEventDialog(Club club) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final venueCtrl = TextEditingController(text: 'Innovation Lab 204');
    final capCtrl = TextEditingController(text: '100');
    int daysAhead = 2;
    bool saving = false;
    String? err;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Post Event for ${club.name}',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 14),
                  if (err != null) ErrorBanner(message: err!),
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Event title'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: descCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Description'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: venueCtrl,
                          decoration: const InputDecoration(labelText: 'Venue'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: capCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Capacity',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: daysAhead,
                    decoration: const InputDecoration(
                      labelText: 'Scheduled for',
                    ),
                    items: const [
                      DropdownMenuItem(value: 0, child: Text('Today')),
                      DropdownMenuItem(value: 1, child: Text('Tomorrow')),
                      DropdownMenuItem(value: 2, child: Text('In 2 days')),
                      DropdownMenuItem(value: 5, child: Text('In 5 days')),
                      DropdownMenuItem(value: 7, child: Text('Next week')),
                    ],
                    onChanged: (v) => setModalState(() => daysAhead = v ?? 2),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: saving
                            ? null
                            : () async {
                                setModalState(() {
                                  saving = true;
                                  err = null;
                                });
                                try {
                                  final now = DateTime.now().toUtc();
                                  final start = DateTime.utc(
                                    now.year,
                                    now.month,
                                    now.day + daysAhead,
                                    17,
                                  );
                                  final created = await client.event.create(
                                    widget.controller.token!,
                                    clubId: club.id!,
                                    title: titleCtrl.text,
                                    description: descCtrl.text,
                                    category: club.category,
                                    venue: venueCtrl.text,
                                    startTime: start,
                                    endTime: start.add(
                                      const Duration(hours: 2),
                                    ),
                                    capacity: int.tryParse(capCtrl.text) ?? 100,
                                  );
                                  await widget.controller.refreshAll();
                                  if (ctx.mounted) Navigator.of(ctx).pop();
                                  if (mounted) {
                                    showCampusSnack(
                                      context,
                                      'Published! Check-in code: ${created.checkInCode}',
                                    );
                                  }
                                } catch (e) {
                                  setModalState(() {
                                    saving = false;
                                    err = widget.controller.formatError(e);
                                  });
                                }
                              },
                        child: Text(saving ? 'Publishing...' : 'Publish Event'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openRecruitmentDialog(Club club) async {
    String status = club.recruitmentStatus;
    final rolesCtrl = TextEditingController(text: club.recruitmentRoles ?? '');
    final urlCtrl = TextEditingController(text: club.recruitmentUrl ?? '');
    final notesCtrl = TextEditingController(text: club.recruitmentNotes ?? '');
    bool saving = false;
    String? err;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Update Recruitment · ${club.name}',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 14),
                  if (err != null) ErrorBanner(message: err!),
                  DropdownButtonFormField<String>(
                    initialValue: status,
                    decoration: const InputDecoration(labelText: 'Live status'),
                    items: const [
                      DropdownMenuItem(value: 'open', child: Text('Open')),
                      DropdownMenuItem(
                        value: 'auditions',
                        child: Text('Auditions'),
                      ),
                      DropdownMenuItem(
                        value: 'interest_form',
                        child: Text('Interest Form'),
                      ),
                      DropdownMenuItem(value: 'closed', child: Text('Closed')),
                    ],
                    onChanged: (v) => setModalState(() => status = v ?? 'open'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: rolesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Roles (comma separated)',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: urlCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Application form URL',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: notesCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Notes for applicants',
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: saving
                            ? null
                            : () async {
                                setModalState(() {
                                  saving = true;
                                  err = null;
                                });
                                try {
                                  await client.club.updateRecruitment(
                                    widget.controller.token!,
                                    clubId: club.id!,
                                    status: status,
                                    deadline:
                                        club.recruitmentDeadline ??
                                        DateTime.now().toUtc().add(
                                          const Duration(days: 7),
                                        ),
                                    roles: rolesCtrl.text,
                                    url: urlCtrl.text,
                                    notes: notesCtrl.text,
                                  );
                                  await widget.controller.refreshAll();
                                  if (ctx.mounted) Navigator.of(ctx).pop();
                                  if (mounted) {
                                    showCampusSnack(
                                      context,
                                      'Recruitment status updated!',
                                    );
                                  }
                                } catch (e) {
                                  setModalState(() {
                                    saving = false;
                                    err = widget.controller.formatError(e);
                                  });
                                }
                              },
                        child: Text(saving ? 'Saving...' : 'Save Changes'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openHandoffDialog(Club club) async {
    String itemType = 'handover_note';
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController();
    final urlCtrl = TextEditingController();
    bool saving = false;
    String? err;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Add Handoff Item · ${club.name}',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 14),
                  if (err != null) ErrorBanner(message: err!),
                  DropdownButtonFormField<String>(
                    initialValue: itemType,
                    decoration: const InputDecoration(labelText: 'Type'),
                    items: const [
                      DropdownMenuItem(
                        value: 'roster',
                        child: Text('Member Roster'),
                      ),
                      DropdownMenuItem(
                        value: 'report',
                        child: Text('Past Event Report'),
                      ),
                      DropdownMenuItem(
                        value: 'doc',
                        child: Text('Template / Doc Link'),
                      ),
                      DropdownMenuItem(
                        value: 'checklist',
                        child: Text('Handover Checklist'),
                      ),
                      DropdownMenuItem(
                        value: 'handover_note',
                        child: Text('Handover Note'),
                      ),
                    ],
                    onChanged: (v) =>
                        setModalState(() => itemType = v ?? 'handover_note'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Title'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: contentCtrl,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Details / Notes',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: urlCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Doc / Sheet URL (optional)',
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: saving
                            ? null
                            : () async {
                                setModalState(() {
                                  saving = true;
                                  err = null;
                                });
                                try {
                                  await client.handoff.create(
                                    widget.controller.token!,
                                    clubId: club.id!,
                                    itemType: itemType,
                                    title: titleCtrl.text,
                                    content: contentCtrl.text,
                                    externalUrl: urlCtrl.text,
                                    academicYear: '2026-27',
                                  );
                                  await _loadHandoff();
                                  if (ctx.mounted) Navigator.of(ctx).pop();
                                  if (mounted) {
                                    showCampusSnack(
                                      context,
                                      'Saved to Handoff Vault!',
                                    );
                                  }
                                } catch (e) {
                                  setModalState(() {
                                    saving = false;
                                    err = widget.controller.formatError(e);
                                  });
                                }
                              },
                        child: Text(saving ? 'Saving...' : 'Save Item'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DemoRoleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool busy;
  final VoidCallback onTap;

  const _DemoRoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.busy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: busy ? null : onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  'Try demo',
                  style: TextStyle(
                    color: color,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward_rounded, size: 15, color: color),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
