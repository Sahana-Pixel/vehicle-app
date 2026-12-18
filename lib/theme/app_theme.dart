import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Available luxury automotive themes for the Vehicle Companion app.
enum AppThemeOption {
  oceanBlue(
    id: 'ocean_blue',
    label: 'Ocean Blue',
    subtitle: 'Deep navy with electric-blue accents',
    previewPrimary: Color(0xFF38BDF8),
    previewSurface: Color(0xFF0C1526),
  ),
  midnightBlack(
    id: 'midnight_black',
    label: 'Midnight Black',
    subtitle: 'Black & graphite with silver accents',
    previewPrimary: Color(0xFFE2E8F0),
    previewSurface: Color(0xFF14171D),
  ),
  ecoGreen(
    id: 'eco_green',
    label: 'Eco Green',
    subtitle: 'Dark forest green with emerald accents',
    previewPrimary: Color(0xFF34D399),
    previewSurface: Color(0xFF0C1F17),
  );

  const AppThemeOption({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.previewPrimary,
    required this.previewSurface,
  });

  final String id;
  final String label;
  final String subtitle;
  final Color previewPrimary;
  final Color previewSurface;

  /// Resolves a persisted theme identifier, falling back to [oceanBlue].
  static AppThemeOption fromId(String? id) {
    // Support legacy 'midnight' id from earlier build.
    if (id == 'midnight') return AppThemeOption.midnightBlack;
    return AppThemeOption.values.firstWhere(
      (option) => option.id == id,
      orElse: () => AppThemeOption.oceanBlue,
    );
  }
}

/// Custom semantic tokens for luxury automotive surfaces, glass cards, and glow.
@immutable
class AutomotivePalette extends ThemeExtension<AutomotivePalette> {
  const AutomotivePalette({
    required this.backgroundGradientTop,
    required this.backgroundGradientBottom,
    required this.glassSurface,
    required this.elevatedSurface,
    required this.subtleBorder,
    required this.accentGlow,
    required this.positiveStatus,
    required this.warningStatus,
    required this.mutedText,
  });

  final Color backgroundGradientTop;
  final Color backgroundGradientBottom;
  final Color glassSurface;
  final Color elevatedSurface;
  final Color subtleBorder;
  final Color accentGlow;
  final Color positiveStatus;
  final Color warningStatus;
  final Color mutedText;

  @override
  AutomotivePalette copyWith({
    Color? backgroundGradientTop,
    Color? backgroundGradientBottom,
    Color? glassSurface,
    Color? elevatedSurface,
    Color? subtleBorder,
    Color? accentGlow,
    Color? positiveStatus,
    Color? warningStatus,
    Color? mutedText,
  }) {
    return AutomotivePalette(
      backgroundGradientTop:
          backgroundGradientTop ?? this.backgroundGradientTop,
      backgroundGradientBottom:
          backgroundGradientBottom ?? this.backgroundGradientBottom,
      glassSurface: glassSurface ?? this.glassSurface,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      subtleBorder: subtleBorder ?? this.subtleBorder,
      accentGlow: accentGlow ?? this.accentGlow,
      positiveStatus: positiveStatus ?? this.positiveStatus,
      warningStatus: warningStatus ?? this.warningStatus,
      mutedText: mutedText ?? this.mutedText,
    );
  }

  @override
  AutomotivePalette lerp(covariant AutomotivePalette? other, double t) {
    if (other is! AutomotivePalette) return this;
    return AutomotivePalette(
      backgroundGradientTop:
          Color.lerp(backgroundGradientTop, other.backgroundGradientTop, t)!,
      backgroundGradientBottom: Color.lerp(
        backgroundGradientBottom,
        other.backgroundGradientBottom,
        t,
      )!,
      glassSurface: Color.lerp(glassSurface, other.glassSurface, t)!,
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t)!,
      subtleBorder: Color.lerp(subtleBorder, other.subtleBorder, t)!,
      accentGlow: Color.lerp(accentGlow, other.accentGlow, t)!,
      positiveStatus: Color.lerp(positiveStatus, other.positiveStatus, t)!,
      warningStatus: Color.lerp(warningStatus, other.warningStatus, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
    );
  }
}

/// Builds luxury dark-mode [ThemeData] for each [AppThemeOption].
class AppTheme {
  const AppTheme._();

  static ThemeData buildTheme(AppThemeOption option) {
    return switch (option) {
      AppThemeOption.oceanBlue => _buildLuxuryDarkTheme(
          primary: const Color(0xFF38BDF8),
          onPrimary: const Color(0xFF041C2C),
          secondary: const Color(0xFF0EA5E9),
          scaffoldBg: const Color(0xFF060C18),
          surface: const Color(0xFF0D1729),
          palette: const AutomotivePalette(
            backgroundGradientTop: Color(0xFF0B162C),
            backgroundGradientBottom: Color(0xFF050A14),
            glassSurface: Color(0xCC0F1B30),
            elevatedSurface: Color(0xFF13223B),
            subtleBorder: Color(0x2838BDF8),
            accentGlow: Color(0x4038BDF8),
            positiveStatus: Color(0xFF22C55E),
            warningStatus: Color(0xFFF59E0B),
            mutedText: Color(0xFF8FA3BF),
          ),
        ),
      AppThemeOption.midnightBlack => _buildLuxuryDarkTheme(
          primary: const Color(0xFFE2E8F0),
          onPrimary: const Color(0xFF090B0E),
          secondary: const Color(0xFF94A3B8),
          scaffoldBg: const Color(0xFF07080A),
          surface: const Color(0xFF121419),
          palette: const AutomotivePalette(
            backgroundGradientTop: Color(0xFF11141A),
            backgroundGradientBottom: Color(0xFF060709),
            glassSurface: Color(0xCC161920),
            elevatedSurface: Color(0xFF1C2029),
            subtleBorder: Color(0x24FFFFFF),
            accentGlow: Color(0x2EE2E8F0),
            positiveStatus: Color(0xFF34D399),
            warningStatus: Color(0xFFFBBF24),
            mutedText: Color(0xFF94A3B8),
          ),
        ),
      AppThemeOption.ecoGreen => _buildLuxuryDarkTheme(
          primary: const Color(0xFF34D399),
          onPrimary: const Color(0xFF042117),
          secondary: const Color(0xFF10B981),
          scaffoldBg: const Color(0xFF05100C),
          surface: const Color(0xFF0B1D16),
          palette: const AutomotivePalette(
            backgroundGradientTop: Color(0xFF0A1D16),
            backgroundGradientBottom: Color(0xFF040B08),
            glassSurface: Color(0xCC0E241B),
            elevatedSurface: Color(0xFF132E23),
            subtleBorder: Color(0x2934D399),
            accentGlow: Color(0x3B34D399),
            positiveStatus: Color(0xFF34D399),
            warningStatus: Color(0xFFF59E0B),
            mutedText: Color(0xFF8BB8A6),
          ),
        ),
    };
  }

  static ThemeData _buildLuxuryDarkTheme({
    required Color primary,
    required Color onPrimary,
    required Color secondary,
    required Color scaffoldBg,
    required Color surface,
    required AutomotivePalette palette,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.dark,
    ).copyWith(
      primary: primary,
      onPrimary: onPrimary,
      secondary: secondary,
      surface: surface,
      onSurface: const Color(0xFFF8FAFC),
      onSurfaceVariant: palette.mutedText,
      outlineVariant: palette.subtleBorder,
      error: const Color(0xFFF87171),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldBg,
      extensions: [palette],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: palette.glassSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: palette.subtleBorder),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

/// Manages and persists the active [AppThemeOption].
class ThemeController extends ChangeNotifier {
  ThemeController({
    AppThemeOption initialTheme = AppThemeOption.oceanBlue,
  }) : _selectedTheme = initialTheme;

  static const String _themePrefKey = 'vehicle_companion_selected_theme';

  AppThemeOption _selectedTheme;

  AppThemeOption get selectedTheme => _selectedTheme;

  ThemeData get themeData => AppTheme.buildTheme(_selectedTheme);

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getString(_themePrefKey);
    final resolved = AppThemeOption.fromId(savedId);
    if (resolved != _selectedTheme) {
      _selectedTheme = resolved;
      notifyListeners();
    }
  }

  Future<void> selectTheme(AppThemeOption option) async {
    if (_selectedTheme == option) return;
    _selectedTheme = option;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themePrefKey, option.id);
  }
}
