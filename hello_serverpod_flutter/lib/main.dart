// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'client.dart';
import 'screens/checkin_screen.dart';
import 'screens/clubs_screen.dart';
import 'screens/events_screen.dart';
import 'screens/recruitment_screen.dart';
import 'screens/workspace_screen.dart';
import 'state/app_controller.dart';
import 'theme/campus_theme.dart';
import 'widgets/common_widgets.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  final controller = AppController();
  controller.initialize();
  runApp(CampusPulseApp(controller: controller));
}

class CampusPulseApp extends StatelessWidget {
  final AppController controller;

  const CampusPulseApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'CampusPulse — College Club & Activity Hub',
          debugShowCheckedModeBanner: false,
          theme: CampusTheme.buildLight(),
          darkTheme: CampusTheme.buildDark(),
          themeMode: controller.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: CampusPulseShell(controller: controller),
        );
      },
    );
  }
}

class CampusPulseShell extends StatelessWidget {
  final AppController controller;

  const CampusPulseShell({super.key, required this.controller});

  static const _destinations = [
    (Icons.local_fire_department_rounded, 'Events', 'Events'),
    (Icons.groups_rounded, 'Clubs', 'Clubs'),
    (Icons.how_to_reg_rounded, 'Recruit', 'Recruitment'),
    (Icons.qr_code_scanner_rounded, 'Check-in', 'Check-in'),
    (Icons.dashboard_customize_rounded, 'Workspace', 'Workspace'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 920;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final body = switch (controller.tabIndex) {
      0 => EventsScreen(controller: controller),
      1 => ClubsScreen(controller: controller),
      2 => RecruitmentScreen(controller: controller),
      3 => CheckInScreen(controller: controller),
      _ => WorkspaceScreen(controller: controller),
    };

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            // Sleek Sidebar Navigation
            Container(
              width: 244,
              decoration: BoxDecoration(
                color: isDark ? CampusTheme.darkCard : CampusTheme.lightCard,
                border: Border(
                  right: BorderSide(
                    color: isDark
                        ? CampusTheme.darkBorder
                        : CampusTheme.lightBorder,
                  ),
                ),
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 22, 16, 20),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  CampusTheme.primary,
                                  CampusTheme.coral,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.bolt_rounded,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CampusPulse',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                                Text(
                                  'Clubs & Activity Hub',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          children: List.generate(_destinations.length, (i) {
                            final d = _destinations[i];
                            final active = controller.tabIndex == i;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Material(
                                color: active
                                    ? CampusTheme.primary.withValues(
                                        alpha: 0.12,
                                      )
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                child: ListTile(
                                  dense: true,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  leading: Icon(
                                    d.$1,
                                    color: active
                                        ? CampusTheme.primary
                                        : theme.colorScheme.onSurfaceVariant,
                                  ),
                                  title: Text(
                                    d.$3,
                                    style: TextStyle(
                                      fontWeight: active
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: active
                                          ? CampusTheme.primary
                                          : theme.colorScheme.onSurface,
                                    ),
                                  ),
                                  onTap: () => controller.setTab(i),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (controller.isSignedIn)
                            Container(
                              padding: const EdgeInsets.all(12),
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: CampusTheme.primary.withValues(
                                  alpha: 0.08,
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundColor: CampusTheme.primary,
                                    child: Text(
                                      controller.user!.name[0].toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.user!.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Text(
                                          CampusTheme.roleLabel(
                                            controller.user!.role,
                                          ),
                                          style: theme.textTheme.labelSmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: FilledButton.icon(
                                onPressed: () =>
                                    showAuthDialog(context, controller),
                                icon: const Icon(Icons.login_rounded, size: 17),
                                label: const Text('Sign In'),
                              ),
                            ),
                          OutlinedButton.icon(
                            onPressed: controller.toggleTheme,
                            icon: Icon(
                              controller.isDarkMode
                                  ? Icons.light_mode_rounded
                                  : Icons.dark_mode_rounded,
                              size: 17,
                            ),
                            label: Text(
                              controller.isDarkMode
                                  ? 'Light Mode'
                                  : 'Dark Mode',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1280),
                  child: body,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Mobile / Narrow Web Layout
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [CampusTheme.primary, CampusTheme.coral],
                ),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.bolt_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'CampusPulse',
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: controller.toggleTheme,
            icon: Icon(
              controller.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
          ),
          if (!controller.isSignedIn)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton(
                onPressed: () => showAuthDialog(context, controller),
                child: const Text('Sign In'),
              ),
            ),
        ],
      ),
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: controller.tabIndex,
        onDestinationSelected: controller.setTab,
        destinations: _destinations
            .map(
              (d) => NavigationDestination(
                icon: Icon(d.$1),
                label: d.$2,
              ),
            )
            .toList(),
      ),
    );
  }
}
