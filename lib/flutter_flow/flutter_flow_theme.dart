import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom TextStyle extension that supports .override() method
/// used throughout FlutterFlow-generated code.
class FFTextStyle extends TextStyle {
  const FFTextStyle({
    super.inherit,
    super.color,
    super.backgroundColor,
    super.fontSize,
    super.fontWeight,
    super.fontStyle,
    super.letterSpacing,
    super.wordSpacing,
    super.textBaseline,
    super.height,
    super.leadingDistribution,
    super.locale,
    super.foreground,
    super.background,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.debugLabel,
    super.fontFamily,
    super.fontFamilyFallback,
    super.overflow,
  });

  factory FFTextStyle.fromTextStyle(TextStyle style) {
    return FFTextStyle(
      color: style.color,
      backgroundColor: style.backgroundColor,
      fontSize: style.fontSize,
      fontWeight: style.fontWeight,
      fontStyle: style.fontStyle,
      letterSpacing: style.letterSpacing,
      wordSpacing: style.wordSpacing,
      textBaseline: style.textBaseline,
      height: style.height,
      fontFamily: style.fontFamily,
      fontFamilyFallback: style.fontFamilyFallback,
      decoration: style.decoration,
      decorationColor: style.decorationColor,
      decorationStyle: style.decorationStyle,
      decorationThickness: style.decorationThickness,
      overflow: style.overflow,
    );
  }

  TextStyle override({
    TextStyle? font,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    double? letterSpacing,
    double? lineHeight,
    List<Shadow>? shadows,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return TextStyle(
      fontFamily: font?.fontFamily ?? fontFamily,
      color: color ?? this.color,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      fontStyle: fontStyle ?? this.fontStyle,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      height: lineHeight ?? height,
      shadows: shadows ?? this.shadows,
      decoration: decoration ?? this.decoration,
      decorationColor: decorationColor ?? this.decorationColor,
      fontFamilyFallback: font?.fontFamilyFallback ?? fontFamilyFallback,
    );
  }
}

class FlutterFlowTheme {
  FlutterFlowTheme._(this.isDark);

  final bool isDark;

  static FlutterFlowTheme of(BuildContext context) {
    return FlutterFlowTheme._(Theme.of(context).brightness == Brightness.dark);
  }

  // ─── Primary Colors ───
  Color get primary => const Color(0xFF0D9488);
  Color get primary10 => const Color(0x1A0D9488);
  Color get primary20 => const Color(0x330D9488);
  Color get primary30 => const Color(0x4D0D9488);
  Color get primary40 => const Color(0x660D9488);
  Color get primary60 => const Color(0x990D9488);
  Color get primary90 => const Color(0xE60D9488);
  Color get onPrimary => const Color(0xFFFFFFFF);

  // ─── Secondary Colors ───
  Color get secondary => const Color(0xFF39D2C0);
  Color get secondary15 => const Color(0x2639D2C0);
  Color get onSecondary => const Color(0xFFFFFFFF);

  // ─── Tertiary ───
  Color get tertiary => const Color(0xFFEE8B60);

  // ─── Background Colors ───
  Color get primaryBackground =>
      isDark ? const Color(0xFF1D2428) : const Color(0xFFF1F4F8);
  Color get secondaryBackground =>
      isDark ? const Color(0xFF14181B) : const Color(0xFFFFFFFF);

  // ─── Text Colors ───
  Color get primaryText =>
      isDark ? const Color(0xFFFFFFFF) : const Color(0xFF14181B);
  Color get secondaryText =>
      isDark ? const Color(0xFF95A1AC) : const Color(0xFF57636C);

  // ─── Accent Colors ───
  Color get accent3 => const Color(0x4D39D2C0);
  Color get accent10 =>
      isDark ? const Color(0x4D0D9488) : const Color(0x1A0D9488);
  Color get accent15 =>
      isDark ? const Color(0x660D9488) : const Color(0x260D9488);

  // ─── Surface Colors ───
  Color get alternate =>
      isDark ? const Color(0xFF262D34) : const Color(0xFFE0E3E7);
  Color get surface20 =>
      isDark ? const Color(0x33000000) : const Color(0x33FFFFFF);
  Color get surface40 =>
      isDark ? const Color(0x66000000) : const Color(0x66FFFFFF);
  Color get surface70 =>
      isDark ? const Color(0xB3000000) : const Color(0xB3FFFFFF);
  Color get surface80 =>
      isDark ? const Color(0xCC000000) : const Color(0xCCFFFFFF);
  Color get surface90 =>
      isDark ? const Color(0xE6000000) : const Color(0xE6FFFFFF);
  Color get onSurface =>
      isDark ? const Color(0xFFFFFFFF) : const Color(0xFF14181B);
  Color get onSurface80 =>
      isDark ? const Color(0xCCFFFFFF) : const Color(0xCC14181B);
  Color get onSurface90 =>
      isDark ? const Color(0xE6FFFFFF) : const Color(0xE614181B);

  // ─── Divider ───
  Color get divider50 =>
      isDark ? const Color(0x80262D34) : const Color(0x80E0E3E7);

  // ─── Background Alpha ───
  Color get background50 =>
      isDark ? const Color(0x801D2428) : const Color(0x80F1F4F8);
  Color get background80 =>
      isDark ? const Color(0xCC1D2428) : const Color(0xCCF1F4F8);

  // ─── Status Colors ───
  Color get success => const Color(0xFF249689);
  Color get success10 => const Color(0x1A249689);
  Color get error => const Color(0xFFFF5963);
  Color get error10 => const Color(0x1AFF5963);
  Color get error20 => const Color(0x33FF5963);
  Color get onError => const Color(0xFFFFFFFF);

  // ─── Typography ───
  FFTextStyle get headlineLarge => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.w600,
          fontSize: 32,
        ),
      );

  FFTextStyle get headlineMedium => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.w600,
          fontSize: 24,
        ),
      );

  FFTextStyle get headlineSmall => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.w600,
          fontSize: 20,
        ),
      );

  FFTextStyle get titleLarge => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.w600,
          fontSize: 22,
        ),
      );

  FFTextStyle get titleMedium => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.w500,
          fontSize: 18,
        ),
      );

  FFTextStyle get titleSmall => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      );

  FFTextStyle get bodyLarge => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.normal,
          fontSize: 16,
        ),
      );

  FFTextStyle get bodyMedium => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.normal,
          fontSize: 14,
        ),
      );

  FFTextStyle get bodySmall => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: primaryText,
          fontWeight: FontWeight.normal,
          fontSize: 12,
        ),
      );

  FFTextStyle get labelLarge => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: secondaryText,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      );

  FFTextStyle get labelMedium => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: secondaryText,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      );

  FFTextStyle get labelSmall => FFTextStyle.fromTextStyle(
        GoogleFonts.poppins(
          color: secondaryText,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      );
}
