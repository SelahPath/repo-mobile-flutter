import 'package:flutter/material.dart';

// ─── Font families ───────────────────────────────────────────────────────────
const kFontDisplay   = 'Satoshi';    // Variable — headings and hero text
const kFontBody      = 'Inter';      // Variable — all UI body copy
const kFontScripture = 'EBGaramond'; // — scripture passages only

// ─── Type scale (sp) ─────────────────────────────────────────────────────────
const kDisplayLarge   = 40.0;
const kDisplayMedium  = 32.0;
const kDisplaySmall   = 26.0;
const kHeadlineLarge  = 22.0;
const kHeadlineMedium = 18.0;
const kHeadlineSmall  = 16.0;
const kBodyLarge      = 15.0;
const kBodyMedium     = 14.0;
const kBodySmall      = 12.0;
const kLabelLarge     = 13.0;
const kLabelMedium    = 11.0;

// ─── TextStyles ──────────────────────────────────────────────────────────────
abstract class AppTextStyles {
  static const displayLarge = TextStyle(
    fontFamily: kFontDisplay,
    fontSize: kDisplayLarge,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.0,
    height: 1.1,
  );

  static const displayMedium = TextStyle(
    fontFamily: kFontDisplay,
    fontSize: kDisplayMedium,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.15,
  );

  static const displaySmall = TextStyle(
    fontFamily: kFontDisplay,
    fontSize: kDisplaySmall,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    height: 1.2,
  );

  static const headlineLarge = TextStyle(
    fontFamily: kFontDisplay,
    fontSize: kHeadlineLarge,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.25,
  );

  static const headlineMedium = TextStyle(
    fontFamily: kFontBody,
    fontSize: kHeadlineMedium,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const headlineSmall = TextStyle(
    fontFamily: kFontBody,
    fontSize: kHeadlineSmall,
    fontWeight: FontWeight.w600,
    height: 1.35,
  );

  static const bodyLarge = TextStyle(
    fontFamily: kFontBody,
    fontSize: kBodyLarge,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  static const bodyMedium = TextStyle(
    fontFamily: kFontBody,
    fontSize: kBodyMedium,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const bodySmall = TextStyle(
    fontFamily: kFontBody,
    fontSize: kBodySmall,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const labelLarge = TextStyle(
    fontFamily: kFontBody,
    fontSize: kLabelLarge,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
  );

  static const labelMedium = TextStyle(
    fontFamily: kFontBody,
    fontSize: kLabelMedium,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
  );

  // ── Scripture-specific styles ─────────────────────────────────────────────
  static const scripturePassage = TextStyle(
    fontFamily: kFontScripture,
    fontSize: 18.0,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    height: 1.8,
    letterSpacing: 0.2,
  );

  static const scriptureReference = TextStyle(
    fontFamily: kFontBody,
    fontSize: kLabelLarge,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
  );
}
