// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import 'confidence_band.dart';

/// All colour tokens for Nirikshak. No other file may hard-code a colour.
abstract final class AppColors {
  // Scalyx design tokens (styles/tokens.css in the Scalyx site).
  static const Color brand50 = Color(0xFFFFF4EC);
  static const Color brand100 = Color(0xFFFFE6D3);
  static const Color brand500 = Color(0xFFFF6A03); // logo, blob, live dots
  static const Color brand600 = Color(0xFFE85F00); // focus ring
  static const Color brand700 = Color(
    0xFFB54800,
  ); // primary fill, white text AA
  static const Color brand800 = Color(0xFF9A3E00); // primary pressed
  static const Color n100 = Color(0xFFF3F1EE);
  static const Color n200 = Color(0xFFE7E4DF);
  static const Color n500 = Color(0xFF78726B);
  static const Color n600 = Color(0xFF5C5752);
  static const Color n700 = Color(0xFF423F3D);
  static const Color n900 = Color(0xFF1D1815);

  static const Color ink = Color(0xFF130F0C);
  static const Color saffron = brand700;
  static const Color saffronSoft = brand50;
  static const Color surface = Color(0xFFFAF9F7);
  static const Color surfaceCard = Color(0xFFFFFFFF);
  static const Color surfaceMuted = n100;
  static const Color border = n200;
  static const Color textPrimary = ink;
  static const Color textSecondary = n600;
  static const Color onAccent = Color(0xFFFFFFFF);

  // Outcome colours (exact spec).
  static const Color outcomePassed = Color(0xFF2E9E6B);
  static const Color outcomePassedBg = Color(0xFFE7F5EE);
  static const Color outcomeNonCompliance = Color(0xFFD2452F);
  static const Color outcomeNonComplianceBg = Color(0xFFFCEBE8);
  static const Color outcomeEvidenceNeeded = Color(0xFFC98F12);
  static const Color outcomeEvidenceNeededBg = Color(0xFFFBF4E1);
  static const Color outcomeNotApplicable = Color(0xFF7A8494);
  static const Color outcomeNotApplicableBg = Color(0xFFEEF0F3);

  // Confidence band colours.
  static const Color bandReliable = outcomePassed;
  static const Color bandReliableBg = outcomePassedBg;
  static const Color bandTentative = outcomeEvidenceNeeded;
  static const Color bandTentativeBg = outcomeEvidenceNeededBg;
  static const Color bandUnreadable = outcomeNonCompliance;
  static const Color bandUnreadableBg = outcomeNonComplianceBg;

  // Store risk badge colours.
  static const Color riskLow = outcomePassed;
  static const Color riskLowBg = outcomePassedBg;
  static const Color riskMedium = outcomeEvidenceNeeded;
  static const Color riskMediumBg = outcomeEvidenceNeededBg;
  static const Color riskHigh = outcomeNonCompliance;
  static const Color riskHighBg = outcomeNonComplianceBg;

  // Inspection workflow surfaces.
  static const Color photoBackdrop = ink;
  static const Color warningBg = outcomeEvidenceNeededBg;
  static const Color warningBorder = outcomeEvidenceNeeded;
  static const Color warningFg = ink;
  static const Color stickerBg = outcomeNonComplianceBg;
  static const Color stickerBorder = outcomeNonCompliance;
  static const Color stickerFg = ink;
  static const Color verifiedBg = outcomePassedBg;
  static const Color verifiedFg = outcomePassed;
}

/// Visual styling and bilingual labels for a server [Outcome].
final class OutcomeStyle {
  const OutcomeStyle({
    required this.outcome,
    required this.color,
    required this.onColor,
    required this.backgroundColor,
    required this.labelEn,
    required this.labelHi,
    required this.icon,
  });

  final Outcome outcome;
  final Color color;
  final Color onColor;
  final Color backgroundColor;
  final String labelEn;
  final String labelHi;
  final IconData icon;

  static const Map<Outcome, OutcomeStyle> _styles = {
    Outcome.passed: OutcomeStyle(
      outcome: Outcome.passed,
      color: AppColors.outcomePassed,
      onColor: AppColors.onAccent,
      backgroundColor: AppColors.outcomePassedBg,
      labelEn: 'Passed',
      labelHi: 'अनुपालन',
      icon: Icons.check_circle_outline,
    ),
    Outcome.potentialNonCompliance: OutcomeStyle(
      outcome: Outcome.potentialNonCompliance,
      color: AppColors.outcomeNonCompliance,
      onColor: AppColors.onAccent,
      backgroundColor: AppColors.outcomeNonComplianceBg,
      labelEn: 'Potential non-compliance',
      labelHi: 'संभावित उल्लंघन',
      icon: Icons.flag_outlined,
    ),
    Outcome.evidenceNeeded: OutcomeStyle(
      outcome: Outcome.evidenceNeeded,
      color: AppColors.outcomeEvidenceNeeded,
      onColor: AppColors.ink,
      backgroundColor: AppColors.outcomeEvidenceNeededBg,
      labelEn: 'Additional evidence needed',
      labelHi: 'अतिरिक्त साक्ष्य आवश्यक',
      icon: Icons.help_outline,
    ),
    Outcome.notApplicable: OutcomeStyle(
      outcome: Outcome.notApplicable,
      color: AppColors.outcomeNotApplicable,
      onColor: AppColors.onAccent,
      backgroundColor: AppColors.outcomeNotApplicableBg,
      labelEn: 'Not applicable',
      labelHi: 'लागू नहीं',
      icon: Icons.remove_circle_outline,
    ),
  };

  /// Returns the [OutcomeStyle] for [outcome].
  static OutcomeStyle of(Outcome outcome) {
    // Every enum value is present in [_styles].
    return _styles[outcome]!;
  }
}

/// Visual styling for a [ConfidenceBand].
final class BandStyle {
  const BandStyle({
    required this.band,
    required this.color,
    required this.backgroundColor,
    required this.label,
  });

  final ConfidenceBand band;
  final Color color;
  final Color backgroundColor;
  final String label;

  static const Map<ConfidenceBand, BandStyle> _styles = {
    ConfidenceBand.reliable: BandStyle(
      band: ConfidenceBand.reliable,
      color: AppColors.bandReliable,
      backgroundColor: AppColors.bandReliableBg,
      label: 'Reliable',
    ),
    ConfidenceBand.tentative: BandStyle(
      band: ConfidenceBand.tentative,
      color: AppColors.bandTentative,
      backgroundColor: AppColors.bandTentativeBg,
      label: 'Check',
    ),
    ConfidenceBand.unreadable: BandStyle(
      band: ConfidenceBand.unreadable,
      color: AppColors.bandUnreadable,
      backgroundColor: AppColors.bandUnreadableBg,
      label: 'Unreadable',
    ),
  };

  /// Returns the [BandStyle] for [band].
  static BandStyle of(ConfidenceBand band) {
    // Every enum value is present in [_styles].
    return _styles[band]!;
  }
}

/// Colour pair for a store's risk score badge.
final class RiskColors {
  const RiskColors({
    required this.foreground,
    required this.background,
  });

  final Color foreground;
  final Color background;

  /// Maps a numeric [riskScore] (0.0–10.0) to semantic badge colours.
  static RiskColors forScore(double riskScore) {
    if (riskScore >= 6.0) {
      return const RiskColors(
        foreground: AppColors.riskHigh,
        background: AppColors.riskHighBg,
      );
    }
    if (riskScore >= 3.0) {
      return const RiskColors(
        foreground: AppColors.riskMedium,
        background: AppColors.riskMediumBg,
      );
    }
    return const RiskColors(
      foreground: AppColors.riskLow,
      background: AppColors.riskLowBg,
    );
  }
}

/// Scalyx elevation tokens (--shadow-card, --shadow-modal, --shadow-glow).
abstract final class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x0D130F0C), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(
      color: Color(0x14130F0C),
      blurRadius: 24,
      spreadRadius: -12,
      offset: Offset(0, 8),
    ),
  ];
  static const List<BoxShadow> modal = [
    BoxShadow(
      color: Color(0x2E130F0C),
      blurRadius: 48,
      spreadRadius: -16,
      offset: Offset(0, 24),
    ),
  ];
  static const List<BoxShadow> glow = [
    BoxShadow(color: Color(0x47FF6A03), blurRadius: 30, offset: Offset(0, 8)),
  ];
}

/// Scalyx radius tokens.
abstract final class AppRadius {
  static const double chip = 6;
  static const double input = 8;
  static const double button = 10;
  static const double card = 12;
  static const double modal = 16;
  static const double panel = 24;
}

/// Single Material 3 light theme for Nirikshak, styled on the Scalyx system.
abstract final class AppTheme {
  /// Loads Manrope through google_fonts. Off by default so widget tests never
  /// fetch fonts over the network; `main()` switches it on for the real app.
  static bool useBrandFont = false;

  static ThemeData get light {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.brand700,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.brand700,
          onPrimary: AppColors.onAccent,
          primaryContainer: AppColors.brand50,
          onPrimaryContainer: AppColors.brand800,
          secondary: AppColors.ink,
          onSecondary: AppColors.onAccent,
          secondaryContainer: AppColors.brand50,
          onSecondaryContainer: AppColors.ink,
          surface: AppColors.surface,
          surfaceTint: Colors.transparent,
          surfaceContainerLowest: AppColors.surfaceCard,
          surfaceContainerLow: AppColors.surfaceCard,
          surfaceContainer: AppColors.surfaceMuted,
          surfaceContainerHigh: AppColors.surfaceMuted,
          onSurface: AppColors.textPrimary,
          onSurfaceVariant: AppColors.textSecondary,
          outline: AppColors.n500,
          outlineVariant: AppColors.border,
          error: AppColors.outcomeNonCompliance,
          errorContainer: AppColors.outcomeNonComplianceBg,
          onErrorContainer: AppColors.outcomeNonCompliance,
        );

    final base = ThemeData(useMaterial3: true, colorScheme: colorScheme);
    final rawText = useBrandFont
        ? GoogleFonts.manropeTextTheme(base.textTheme)
        : base.textTheme;
    final textTheme = rawText
        .copyWith(
          headlineMedium: rawText.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
          ),
          headlineSmall: rawText.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
          ),
          titleLarge: rawText.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
          titleMedium: rawText.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        )
        .apply(
          bodyColor: AppColors.n700,
          displayColor: AppColors.ink,
        );

    const pill = StadiumBorder();
    const buttonText = TextStyle(fontSize: 14, fontWeight: FontWeight.w600);

    return base.copyWith(
      textTheme: textTheme,
      scaffoldBackgroundColor: AppColors.surface,
      splashFactory: InkSparkle.splashFactory,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        shadowColor: AppColors.border,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(color: AppColors.ink),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfaceCard,
        selectedColor: AppColors.brand50,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceCard,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.n500),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.brand600, width: 2),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surfaceCard,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.panel),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.n900,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.brand500,
        linearTrackColor: AppColors.brand100,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surfaceCard,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.brand50,
        elevation: 0,
        shadowColor: AppColors.border,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? AppColors.ink : AppColors.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? AppColors.brand700 : AppColors.textSecondary,
          );
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          backgroundColor: AppColors.ink,
          foregroundColor: AppColors.onAccent,
          elevation: 0,
          shape: pill,
          textStyle: buttonText,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style:
            FilledButton.styleFrom(
              minimumSize: const Size(48, 48),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              backgroundColor: AppColors.brand700,
              foregroundColor: AppColors.onAccent,
              disabledBackgroundColor: AppColors.n200,
              shape: pill,
              textStyle: buttonText,
            ).copyWith(
              overlayColor: const WidgetStatePropertyAll(Color(0x1AFFFFFF)),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          foregroundColor: AppColors.ink,
          side: const BorderSide(color: Color(0x33130F0C)),
          shape: pill,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.brand700,
          textStyle: buttonText,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(48, 48),
        ),
      ),
    );
  }
}
