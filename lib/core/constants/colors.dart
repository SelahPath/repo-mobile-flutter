import 'package:flutter/material.dart';

// ─── Background & Surface ─────────────────────────────────────────────────────
const kColorBackground  = Color(0xFF0A0714); // Deep space
const kColorSurface     = Color(0xFF120E24); // Elevated surface
const kColorSurfaceHigh = Color(0xFF1C1638); // Card / modal surface

// ─── Brand ───────────────────────────────────────────────────────────────────
const kColorPrimary      = Color(0xFF7C5CFC); // Electric indigo
const kColorPrimaryLight = Color(0xFFAA8FFF); // Soft lavender
const kColorAccent       = Color(0xFFF5A623); // Sacred gold
const kColorAccentSoft   = Color(0xFFFFC85A); // Warm honey

// ─── Glass ───────────────────────────────────────────────────────────────────
const kColorGlassFill    = Color(0x12FFFFFF); // 7% white fill
const kColorGlassBorder  = Color(0x29FFFFFF); // 16% white border
const kColorGlassShimmer = Color(0x1AFFFFFF); // Specular highlight

// ─── Text ────────────────────────────────────────────────────────────────────
const kColorTextPrimary  = Color(0xFFF2EFFF); // Near-white warm
const kColorTextSecond   = Color(0x99F2EFFF); // 60% opacity
const kColorTextTertiary = Color(0x4DF2EFFF); // 30% opacity
const kColorTextAccent   = Color(0xFFF5A623); // Gold text (scripture refs)

// ─── Status ──────────────────────────────────────────────────────────────────
const kColorSuccess = Color(0xFF4ADE80);
const kColorWarning = Color(0xFFFBBF24);
const kColorError   = Color(0xFFF87171);
const kColorInfo    = Color(0xFF60A5FA);

// ─── Gradients ───────────────────────────────────────────────────────────────
const kGradientAurora = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFF7C5CFC),
    Color(0xFF3B1FA8),
    Color(0xFF0A0714),
  ],
  stops: [0.0, 0.45, 1.0],
);

const kGradientGold = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFF5A623), Color(0xFFFFC85A)],
);

const kGradientGlass = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0x1EFFFFFF), Color(0x05FFFFFF)],
);
