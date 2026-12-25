import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

/// Color tokens for the architectural drafting-studio visual system.
abstract final class AppColors {
  static const paper = Color(0xFFF4F1EA);
  static const paperElevated = Color(0xFFFAF8F3);
  static const surfaceMuted = Color(0xFFEBE6DA);
  static const hairline = Color(0xFFD5CEBE);
  static const hairlineStrong = Color(0xFFB9B09C);

  static const ink = Color(0xFF141518);
  static const inkSecondary = Color(0xFF4F535C);
  static const inkMuted = Color(0xFF767980);

  static const spruce = Color(0xFF103A34);
  static const spruceHover = Color(0xFF185148);
  static const spruceSoft = Color(0xFFE1ECE9);

  static const signalCoral = Color(0xFFD94B2B);
  static const online = Color(0xFF15803D);
  static const onlineSoft = Color(0xFFE0F2E6);
  static const checking = Color(0xFFB45309);
  static const checkingSoft = Color(0xFFFBF0DC);
  static const offline = Color(0xFFB42318);
  static const offlineSoft = Color(0xFFFCE6E4);
}

abstract final class AppTheme {
  static TextStyle mono({
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.w500,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.ibmPlexMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? AppColors.inkSecondary,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle display({
    double fontSize = 40,
    FontWeight fontWeight = FontWeight.w600,
    Color? color,
    double height = 1.05,
    double letterSpacing = -0.8,
  }) {
    return GoogleFonts.fraunces(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? AppColors.ink,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static ThemeData build() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.spruce,
      onPrimary: AppColors.paperElevated,
      primaryContainer: AppColors.spruceSoft,
      onPrimaryContainer: AppColors.spruce,
      secondary: AppColors.signalCoral,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFFCE7E1),
      onSecondaryContainer: Color(0xFF7D2310),
      error: AppColors.offline,
      onError: Colors.white,
      errorContainer: AppColors.offlineSoft,
      onErrorContainer: Color(0xFF7A1811),
      surface: AppColors.paperElevated,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkSecondary,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: AppColors.paperElevated,
      surfaceContainer: AppColors.paper,
      surfaceContainerHigh: AppColors.surfaceMuted,
      surfaceContainerHighest: Color(0xFFE3DDD0),
      outline: AppColors.hairlineStrong,
      outlineVariant: AppColors.hairline,
      shadow: Color(0x18141518),
      scrim: Color(0x66141518),
      inverseSurface: AppColors.ink,
      onInverseSurface: AppColors.paperElevated,
      inversePrimary: Color(0xFF83C7BC),
    );

    final baseTextTheme = GoogleFonts.ibmPlexSansTextTheme().apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    );

    final textTheme = baseTextTheme.copyWith(
      displayLarge: display(fontSize: 52, letterSpacing: -1.4),
      displayMedium: display(fontSize: 40, letterSpacing: -1.0),
      displaySmall: display(fontSize: 32, letterSpacing: -0.6),
      headlineLarge: display(fontSize: 28, letterSpacing: -0.5),
      headlineMedium: display(fontSize: 24, letterSpacing: -0.4),
      headlineSmall: display(fontSize: 20, letterSpacing: -0.2),
      titleLarge: GoogleFonts.ibmPlexSans(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
        letterSpacing: -0.2,
      ),
      titleMedium: GoogleFonts.ibmPlexSans(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
      bodyLarge: GoogleFonts.ibmPlexSans(
        fontSize: 15,
        height: 1.5,
        color: AppColors.ink,
      ),
      bodyMedium: GoogleFonts.ibmPlexSans(
        fontSize: 14,
        height: 1.45,
        color: AppColors.inkSecondary,
      ),
      bodySmall: GoogleFonts.ibmPlexSans(
        fontSize: 12,
        height: 1.4,
        color: AppColors.inkMuted,
      ),
      labelLarge: GoogleFonts.ibmPlexSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.ibmPlexMono(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.3,
      ),
      labelSmall: GoogleFonts.ibmPlexMono(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.6,
      ),
    );

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: AppColors.hairlineStrong, width: 1),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.paper,
      textTheme: textTheme,
      extensions: [
        AuthIdpTheme.defaultTheme(
          colorScheme: colorScheme,
          borderColor: AppColors.spruce,
        ),
      ],
      dividerTheme: const DividerThemeData(
        color: AppColors.hairline,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.spruce, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.offline, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.offline, width: 1.6),
        ),
        labelStyle: GoogleFonts.ibmPlexSans(
          fontSize: 13,
          color: AppColors.inkSecondary,
        ),
        hintStyle: GoogleFonts.ibmPlexSans(
          fontSize: 13,
          color: AppColors.inkMuted,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.spruce,
          foregroundColor: AppColors.paperElevated,
          elevation: 0,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: GoogleFonts.ibmPlexSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          side: const BorderSide(color: AppColors.hairlineStrong, width: 1),
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: GoogleFonts.ibmPlexSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.spruce,
          textStyle: GoogleFonts.ibmPlexSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: GoogleFonts.ibmPlexSans(
          color: AppColors.paperElevated,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
