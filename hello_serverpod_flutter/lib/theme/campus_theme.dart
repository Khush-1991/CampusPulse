// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Shared design tokens and theming for CampusPulse.
class CampusTheme {
  static const primary = Color(0xFF4F46E5); // Electric Indigo
  static const secondary = Color(0xFF7C3AED); // Violet
  static const coral = Color(0xFFE11D48); // Live / Urgent Accent
  static const emerald = Color(0xFF059669); // Open / Verified
  static const amber = Color(0xFFD97706); // Auditions / Pending
  static const sky = Color(0xFF0284C7); // Interest Form

  static const lightSurface = Color(0xFFF6F7FB);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightBorder = Color(0xFFE5E7EB);

  static const darkSurface = Color(0xFF0B0F19);
  static const darkCard = Color(0xFF131926);
  static const darkBorder = Color(0xFF263042);

  static const clubCategories = [
    'All',
    'Tech',
    'Cultural',
    'Design',
    'Literary',
    'Sports',
    'Entrepreneurship',
    'Social',
  ];

  static ThemeData buildLight() {
    final base = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      surface: lightSurface,
    );
    final textTheme = GoogleFonts.interTextTheme(ThemeData.light().textTheme);
    return ThemeData(
      useMaterial3: true,
      colorScheme: base.copyWith(
        primary: primary,
        secondary: secondary,
        surface: lightSurface,
        surfaceContainerLowest: lightCard,
      ),
      scaffoldBackgroundColor: lightSurface,
      textTheme: textTheme.copyWith(
        displaySmall: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.8,
          color: const Color(0xFF0F172A),
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          color: const Color(0xFF0F172A),
        ),
        headlineSmall: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: const Color(0xFF0F172A),
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: const Color(0xFF0F172A),
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w600,
          color: const Color(0xFF0F172A),
        ),
      ),
      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: lightBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primary, width: 1.8),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    );
  }

  static ThemeData buildDark() {
    final base = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.dark,
      surface: darkSurface,
    );
    final textTheme = GoogleFonts.interTextTheme(ThemeData.dark().textTheme);
    return ThemeData(
      useMaterial3: true,
      colorScheme: base.copyWith(
        primary: const Color(0xFF818CF8),
        secondary: const Color(0xFFA78BFA),
        surface: darkSurface,
        surfaceContainerLowest: darkCard,
      ),
      scaffoldBackgroundColor: darkSurface,
      textTheme: textTheme.copyWith(
        displaySmall: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.8,
          color: Colors.white,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          color: Colors.white,
        ),
        headlineSmall: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: Colors.white,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: Colors.white,
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: darkBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF818CF8), width: 1.8),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    );
  }

  static Color parseHex(String hex, {Color fallback = primary}) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final value = int.tryParse('FF$cleaned', radix: 16);
      if (value != null) return Color(value);
    }
    return fallback;
  }

  static IconData clubIcon(String name) {
    return switch (name) {
      'code' => Icons.code_rounded,
      'music_note' => Icons.music_note_rounded,
      'palette' => Icons.palette_rounded,
      'precision_manufacturing' => Icons.precision_manufacturing_rounded,
      'rocket_launch' => Icons.rocket_launch_rounded,
      'menu_book' => Icons.menu_book_rounded,
      'directions_run' => Icons.directions_run_rounded,
      'eco' => Icons.eco_rounded,
      _ => Icons.groups_rounded,
    };
  }

  static (String, Color) recruitmentStyle(String status) {
    return switch (status) {
      'open' => ('Open', emerald),
      'auditions' => ('Auditions', coral),
      'interest_form' => ('Interest Form', sky),
      'closed' => ('Closed', const Color(0xFF64748B)),
      _ => (status, const Color(0xFF64748B)),
    };
  }

  static String roleLabel(String role) {
    return switch (role) {
      'admin' => 'Council Admin',
      'club_lead' => 'Club Lead',
      _ => 'Student',
    };
  }

  static String formatShortDate(DateTime utc) {
    final dt = utc.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${weekdays[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}';
  }

  static String formatTimeRange(DateTime startUtc, DateTime endUtc) {
    String fmt(DateTime d) {
      final local = d.toLocal();
      final hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
      final min = local.minute.toString().padLeft(2, '0');
      final ampm = local.hour >= 12 ? 'PM' : 'AM';
      return '$hour12:$min $ampm';
    }

    return '${fmt(startUtc)} – ${fmt(endUtc)}';
  }

  static String formatDeadlineLabel(DateTime? deadlineUtc) {
    if (deadlineUtc == null) return 'Rolling basis';
    final diff = deadlineUtc.toLocal().difference(DateTime.now());
    if (diff.isNegative) return 'Ended';
    if (diff.inHours < 24) return '${diff.inHours.clamp(1, 23)}h left';
    final days = diff.inDays;
    return days == 1 ? '1 day left' : '$days days left';
  }

  static String formatMonthDay(DateTime utc) {
    final dt = utc.toLocal();
    const months = [
      'JAN',
      'FEB',
      'MAR',
      'APR',
      'MAY',
      'JUN',
      'JUL',
      'AUG',
      'SEP',
      'OCT',
      'NOV',
      'DEC',
    ];
    return '${months[dt.month - 1]}\n${dt.day}';
  }
}
