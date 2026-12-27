// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../state/app_controller.dart';
import '../theme/campus_theme.dart';
import '../utils/web_helpers.dart';
import '../widgets/club_detail_sheet.dart';
import '../widgets/common_widgets.dart';

class RecruitmentScreen extends StatefulWidget {
  final AppController controller;

  const RecruitmentScreen({super.key, required this.controller});

  @override
  State<RecruitmentScreen> createState() => _RecruitmentScreenState();
}

class _RecruitmentScreenState extends State<RecruitmentScreen> {
  String _statusFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final theme = Theme.of(context);
    final allApproved = c.clubs;
    final filtered = _statusFilter == 'all'
        ? allApproved
        : allApproved
              .where((club) => club.recruitmentStatus == _statusFilter)
              .toList();

    final openCount = allApproved
        .where((x) => x.recruitmentStatus == 'open')
        .length;
    final auditionCount = allApproved
        .where((x) => x.recruitmentStatus == 'auditions')
        .length;
    final interestCount = allApproved
        .where((x) => x.recruitmentStatus == 'interest_form')
        .length;

    return RefreshIndicator(
      onRefresh: c.refreshAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text('Recruitment Hub', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Live recruitment status, roles, deadlines, and application links — no missed club rush.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),

          LayoutBuilder(
            builder: (_, constraints) {
              final cols = constraints.maxWidth >= 700 ? 3 : 1;
              final spacing = 12.0;
              final w = (constraints.maxWidth - spacing * (cols - 1)) / cols;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  SizedBox(
                    width: w,
                    child: MetricCard(
                      label: openCount == 1
                          ? 'Open Application'
                          : 'Open Applications',
                      value: '$openCount',
                      icon: Icons.check_circle_outline_rounded,
                      color: CampusTheme.emerald,
                    ),
                  ),
                  SizedBox(
                    width: w,
                    child: MetricCard(
                      label: auditionCount == 1
                          ? 'Live Audition'
                          : 'Live Auditions',
                      value: '$auditionCount',
                      icon: Icons.mic_external_on_rounded,
                      color: CampusTheme.coral,
                    ),
                  ),
                  SizedBox(
                    width: w,
                    child: MetricCard(
                      label: interestCount == 1
                          ? 'Interest Form'
                          : 'Interest Forms',
                      value: '$interestCount',
                      icon: Icons.edit_note_rounded,
                      color: CampusTheme.sky,
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  [
                    ('all', 'All Clubs'),
                    ('open', 'Open'),
                    ('auditions', 'Auditions'),
                    ('interest_form', 'Interest Form'),
                    ('closed', 'Closed'),
                  ].map((pair) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(pair.$2),
                        selected: _statusFilter == pair.$1,
                        onSelected: (_) =>
                            setState(() => _statusFilter = pair.$1),
                      ),
                    );
                  }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          if (filtered.isEmpty)
            EmptyStateCard(
              icon: Icons.how_to_reg_outlined,
              title: 'No clubs in this status',
              message:
                  'Switch the filter above to see other recruitment openings.',
              action: FilledButton.tonal(
                onPressed: () => setState(() => _statusFilter = 'all'),
                child: const Text('Show All'),
              ),
            )
          else
            ...filtered.map(
              (club) => _RecruitmentCard(club: club, controller: c),
            ),
        ],
      ),
    );
  }
}

class _RecruitmentCard extends StatelessWidget {
  final Club club;
  final AppController controller;

  const _RecruitmentCard({required this.club, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rec = CampusTheme.recruitmentStyle(club.recruitmentStatus);
    final deadline = CampusTheme.formatDeadlineLabel(club.recruitmentDeadline);
    final roles = (club.recruitmentRoles ?? '')
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () =>
            showClubDetailDialog(context, club: club, controller: controller),
        child: Padding(
          padding: const EdgeInsets.all(18),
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
                              club.name,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            StatusPill(label: rec.$1, color: rec.$2),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          club.tagline,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: rec.$2.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      deadline,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: rec.$2,
                      ),
                    ),
                  ),
                ],
              ),
              if (roles.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: roles
                      .map(
                        (role) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            role,
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
              if (club.recruitmentNotes != null) ...[
                const SizedBox(height: 10),
                Text(
                  club.recruitmentNotes!,
                  style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
                ),
              ],
              const SizedBox(height: 14),
              Row(
                children: [
                  if (club.recruitmentDeadline != null)
                    Text(
                      'Deadline: ${CampusTheme.formatShortDate(club.recruitmentDeadline!)}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  const Spacer(),
                  if (club.recruitmentUrl != null &&
                      club.recruitmentStatus != 'closed')
                    FilledButton.icon(
                      onPressed: () =>
                          openExternalUrl(context, club.recruitmentUrl!),
                      icon: const Icon(Icons.open_in_new_rounded, size: 16),
                      label: const Text('Apply Now'),
                      style: FilledButton.styleFrom(backgroundColor: rec.$2),
                    )
                  else
                    OutlinedButton(
                      onPressed: () => showClubDetailDialog(
                        context,
                        club: club,
                        controller: controller,
                      ),
                      child: const Text('View Club'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
