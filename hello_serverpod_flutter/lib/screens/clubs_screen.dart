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

class ClubsScreen extends StatefulWidget {
  final AppController controller;

  const ClubsScreen({super.key, required this.controller});

  @override
  State<ClubsScreen> createState() => _ClubsScreenState();
}

class _ClubsScreenState extends State<ClubsScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchCtrl.text = widget.controller.clubSearch;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final cols = width >= 1200
        ? 3
        : width >= 740
        ? 2
        : 1;

    return RefreshIndicator(
      onRefresh: c.refreshAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Club Directory',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Discover every club, connect on WhatsApp/Instagram/Discord, and follow favorites.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.icon(
                onPressed: () => _openProposeClubDialog(context),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(c.isAdmin ? 'Add Club' : 'Propose Club'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          TextField(
            controller: _searchCtrl,
            onChanged: (v) => c.refreshClubs(search: v),
            decoration: InputDecoration(
              hintText: 'Search clubs, interests, or roles...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchCtrl.text.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        _searchCtrl.clear();
                        c.refreshClubs(search: '');
                      },
                      icon: const Icon(Icons.clear_rounded),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: CampusTheme.clubCategories.map((cat) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: c.clubCategory == cat,
                    onSelected: (_) => c.refreshClubs(category: cat),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          if (c.error != null)
            ErrorBanner(message: c.error!, onRetry: c.refreshAll),

          if (c.clubs.isEmpty)
            EmptyStateCard(
              icon: Icons.groups_outlined,
              title: 'No clubs found',
              message:
                  'Try clearing your search query or selecting another category.',
              action: FilledButton.tonal(
                onPressed: () {
                  _searchCtrl.clear();
                  c.refreshClubs(
                    category: 'All',
                    search: '',
                    recruitmentStatus: 'all',
                  );
                },
                child: const Text('Show All Clubs'),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 266,
              ),
              itemCount: c.clubs.length,
              itemBuilder: (_, i) => _ClubCard(club: c.clubs[i], controller: c),
            ),
        ],
      ),
    );
  }

  Future<void> _openProposeClubDialog(BuildContext context) async {
    final c = widget.controller;
    if (!c.isSignedIn) {
      final ok = await showAuthDialog(
        context,
        c,
        reason: 'Sign in to propose a new student club.',
      );
      if (!ok || !context.mounted) return;
    }

    final nameCtrl = TextEditingController();
    final taglineCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final waCtrl = TextEditingController();
    final igCtrl = TextEditingController();
    String category = 'Tech';
    String colorHex = '#4F46E5';
    String? err;
    bool saving = false;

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
                    c.isAdmin ? 'Create Official Club' : 'Propose a New Club',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c.isAdmin
                        ? 'Will appear immediately in the directory.'
                        : 'Submitted to the Clubs Council for approval.',
                    style: Theme.of(ctx).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  if (err != null) ErrorBanner(message: err!),
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Club name'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: CampusTheme.clubCategories
                        .where((e) => e != 'All')
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) =>
                        setModalState(() => category = v ?? 'Tech'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: taglineCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Short tagline',
                    ),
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
                        child: TextField(
                          controller: waCtrl,
                          decoration: const InputDecoration(
                            labelText: 'WhatsApp URL (optional)',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: igCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Instagram @handle',
                          ),
                        ),
                      ),
                    ],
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
                                  final created = await client.club.create(
                                    c.token!,
                                    name: nameCtrl.text,
                                    category: category,
                                    tagline: taglineCtrl.text,
                                    description: descCtrl.text,
                                    colorHex: colorHex,
                                    iconName: 'groups',
                                    whatsappUrl: waCtrl.text,
                                    instagramHandle: igCtrl.text,
                                  );
                                  await c.refreshAll();
                                  if (ctx.mounted) Navigator.of(ctx).pop();
                                  if (context.mounted) {
                                    showCampusSnack(
                                      context,
                                      created.approvalStatus == 'approved'
                                          ? 'Created ${created.name}!'
                                          : 'Submitted ${created.name} for Council approval!',
                                    );
                                  }
                                } catch (e) {
                                  setModalState(() {
                                    saving = false;
                                    err = c.formatError(e);
                                  });
                                }
                              },
                        child: Text(saving ? 'Submitting...' : 'Submit'),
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

class _ClubCard extends StatelessWidget {
  final Club club;
  final AppController controller;

  const _ClubCard({required this.club, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rec = CampusTheme.recruitmentStyle(club.recruitmentStatus);
    final bookmarked = controller.bookmarkedClubIds.contains(club.id);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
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
                  const Spacer(),
                  IconButton(
                    tooltip: bookmarked ? 'Remove bookmark' : 'Follow club',
                    onPressed: () async {
                      if (!controller.isSignedIn) {
                        final ok = await showAuthDialog(context, controller);
                        if (!ok || !context.mounted) return;
                      }
                      final saved = await controller.toggleBookmark(club.id!);
                      if (context.mounted) {
                        showCampusSnack(
                          context,
                          saved
                              ? 'Following ${club.name}'
                              : 'Unfollowed ${club.name}',
                        );
                      }
                    },
                    icon: Icon(
                      bookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: bookmarked ? CampusTheme.primary : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      club.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (club.isFeatured)
                    const Icon(
                      Icons.verified_rounded,
                      size: 17,
                      color: CampusTheme.primary,
                    ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                club.tagline,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  StatusPill(
                    label: club.category,
                    color: CampusTheme.parseHex(club.colorHex),
                  ),
                  StatusPill(label: rec.$1, color: rec.$2),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  Icon(
                    Icons.people_outline_rounded,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${club.memberCount} members',
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  if (club.whatsappUrl != null)
                    IconButton(
                      tooltip: 'WhatsApp',
                      visualDensity: VisualDensity.compact,
                      onPressed: () =>
                          openExternalUrl(context, club.whatsappUrl!),
                      icon: const Icon(
                        Icons.chat_rounded,
                        size: 17,
                        color: CampusTheme.emerald,
                      ),
                    ),
                  if (club.instagramHandle != null)
                    IconButton(
                      tooltip: club.instagramHandle!,
                      visualDensity: VisualDensity.compact,
                      onPressed: () => openExternalUrl(
                        context,
                        'https://instagram.com/${club.instagramHandle!.replaceAll('@', '')}',
                      ),
                      icon: const Icon(
                        Icons.camera_alt_outlined,
                        size: 17,
                        color: CampusTheme.coral,
                      ),
                    ),
                  if (club.discordUrl != null)
                    IconButton(
                      tooltip: 'Discord',
                      visualDensity: VisualDensity.compact,
                      onPressed: () =>
                          openExternalUrl(context, club.discordUrl!),
                      icon: const Icon(
                        Icons.forum_outlined,
                        size: 17,
                        color: CampusTheme.primary,
                      ),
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
