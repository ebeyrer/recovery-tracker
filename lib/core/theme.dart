// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Semantic colors shared by charts and summary tiles, so pain, sleep and
/// mood look the same everywhere in the app.
abstract final class AppColors {
  static const seed = Color(0xFF3B5BDB);
  static const pain = Color(0xFFE8590C);
  static const painSoft = Color(0xFFFFE8D9);
  static const sleep = Color(0xFF5F3DC4);
  static const sleepSoft = Color(0xFFEDE7FF);
  // Foreground colors are dark enough for WCAG AA on white and on their soft
  // backgrounds: 4.5:1 where they color text, 3:1 for icons and chart lines.
  /// Icons and chart lines only: 4.2:1 on [moodSoft] is below the 4.5:1 that
  /// text needs.
  static const mood = Color(0xFFB35C00);
  static const moodSoft = Color(0xFFFFF3BF);
  static const good = Color(0xFF237A35);
  static const goodSoft = Color(0xFFD3F9D8);
  static const bad = Color(0xFFC92A2A);
  static const badSoft = Color(0xFFFFE3E3);
  static const neutralSoft = Color(0xFFE9ECEF);
  static const background = Color(0xFFF5F6FA);
  static const outline = Color(0xFFE6E8EF);
  /// Text on [neutralSoft] chips.
  static const neutralText = Color(0xFF495057);

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF364FC7), Color(0xFF5F3DC4), Color(0xFF862E9C)],
  );
}

/// Widest the main column grows on tablets and desktop web.
const double kContentMaxWidth = 1120;

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: AppColors.seed, brightness: Brightness.light)
      .copyWith(surface: Colors.white);
  final base = ThemeData(useMaterial3: true, colorScheme: scheme);
  // ThemeData.textTheme carries no font sizes until Theme.of localizes it, and
  // component themes (AppBar, NavigationBar, TabBar) use their styles as-is,
  // so any style handed to them would fall back to 14px. Take the size from the
  // typography geometry and layer the app's text theme on top.
  TextStyle? sized(TextStyle? Function(TextTheme t) pick) =>
      pick(base.typography.englishLike)?.merge(pick(base.textTheme));
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.background,
    textTheme: base.textTheme.copyWith(
      headlineSmall: base.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.4),
      titleLarge: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.2),
      titleMedium: base.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: sized((t) => t.titleLarge)?.copyWith(
        fontWeight: FontWeight.w700, color: scheme.onSurface, letterSpacing: -0.2),
    ),
    cardTheme: const CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.outline),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: scheme.primaryContainer,
      elevation: 0,
      height: 68,
      labelTextStyle: WidgetStateProperty.resolveWith((s) => sized((t) => t.labelMedium)?.copyWith(
        fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
        color: s.contains(WidgetState.selected) ? scheme.onSurface : scheme.onSurfaceVariant,
      )),
    ),
    tabBarTheme: TabBarThemeData(
      labelStyle: sized((t) => t.titleSmall)?.copyWith(fontWeight: FontWeight.w700),
      unselectedLabelStyle: sized((t) => t.titleSmall)?.copyWith(fontWeight: FontWeight.w500),
      dividerColor: AppColors.outline,
      indicatorSize: TabBarIndicatorSize.label,
      labelColor: scheme.primary,
      unselectedLabelColor: scheme.onSurfaceVariant,
    ),
  );
}
