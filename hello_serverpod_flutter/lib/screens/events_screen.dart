// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../state/app_controller.dart';
import '../theme/campus_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/event_card.dart';

class EventsScreen extends StatelessWidget {
  final AppController controller;

  const EventsScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = controller.stats;
    final width = MediaQuery.sizeOf(context).width;
    final cols = width >= 1220
        ? 3
        : width >= 760
        ? 2
        : 1;

    return RefreshIndicator(
      onRefresh: controller.refreshAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          // Hero Banner
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF4F46E5),
                  Color(0xFF7C3AED),
                  Color(0xFFBE185D),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: CampusTheme.primary.withValues(alpha: 0.25),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'LIVE CAMPUS PULSE · WEB & PWA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.7,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  "What's happening\non campus this week",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: width >= 760 ? 34 : 26,
                    fontWeight: FontWeight.w800,
                    height: 1.12,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Text(
                    'Every club event, live recruitment deadline, 1-click RSVP, and instant QR check-in in one lightweight web hub — zero app fatigue.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 14.5,
                      height: 1.45,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: () => controller.setTab(2),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: CampusTheme.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                      ),
                      icon: const Icon(Icons.how_to_reg_rounded, size: 18),
                      label: const Text('Explore Recruitments'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => controller.setTab(3),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.55),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                      ),
                      icon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
                      label: const Text('Quick Check-in'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),
          if (controller.error != null)
            ErrorBanner(
              message: controller.error!,
              onRetry: controller.refreshAll,
            ),

          // KPI Strip
          if (stats != null)
            LayoutBuilder(
              builder: (context, constraints) {
                final metricCols = constraints.maxWidth >= 820 ? 4 : 2;
                final spacing = 12.0;
                final itemWidth =
                    (constraints.maxWidth - spacing * (metricCols - 1)) /
                    metricCols;
                final cards = [
                  MetricCard(
                    label: 'Upcoming Events',
                    value: '${stats.upcomingEvents}',
                    icon: Icons.event_available_rounded,
                    color: CampusTheme.primary,
                  ),
                  MetricCard(
                    label: 'Active Clubs',
                    value: '${stats.totalClubs}',
                    icon: Icons.groups_rounded,
                    color: CampusTheme.secondary,
                  ),
                  MetricCard(
                    label: 'Recruiting Now',
                    value: '${stats.openRecruitments}',
                    icon: Icons.campaign_rounded,
                    color: CampusTheme.emerald,
                  ),
                  MetricCard(
                    label: 'Total RSVPs',
                    value: '${stats.totalRsvps}',
                    icon: Icons.local_fire_department_rounded,
                    color: CampusTheme.coral,
                  ),
                ];
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: cards
                      .map((c) => SizedBox(width: itemWidth, child: c))
                      .toList(),
                );
              },
            ),

          const SizedBox(height: 22),

          // Timeframe & Category Filters
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: [
              Text('Events Feed', style: theme.textTheme.headlineSmall),
              SegmentedButton<String>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: 'all', label: Text('All')),
                  ButtonSegment(value: 'today', label: Text('Today')),
                  ButtonSegment(value: 'week', label: Text('This Week')),
                ],
                selected: {controller.eventTimeframe},
                onSelectionChanged: (sel) =>
                    controller.refreshEvents(timeframe: sel.first),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: CampusTheme.clubCategories.map((cat) {
                final selected = controller.eventCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => controller.refreshEvents(category: cat),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          if (controller.isLoading && controller.events.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 60),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (controller.events.isEmpty)
            EmptyStateCard(
              icon: Icons.event_busy_rounded,
              title: 'No events match this filter',
              message:
                  'Try switching back to "All" timeframes or categories to see upcoming campus activities.',
              action: FilledButton.tonal(
                onPressed: () =>
                    controller.refreshEvents(timeframe: 'all', category: 'All'),
                child: const Text('Reset Filters'),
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
                mainAxisExtent: 392,
              ),
              itemCount: controller.events.length,
              itemBuilder: (_, i) => EventCard(
                detail: controller.events[i],
                controller: controller,
              ),
            ),
        ],
      ),
    );
  }
}
