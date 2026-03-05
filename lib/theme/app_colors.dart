import 'package:flutter/material.dart';

/// Design tokens sourced from the CRM-Designs Figma file (node 152-800,
/// "Semantic colors") and supplemented with values from the JM-Matrix
/// home screen (node 20158-63884).
///
/// Token names match the Figma variable path exactly so they're easy to
/// cross-reference (e.g. `AppColors.background2` ↔ `Background/2`).
abstract final class AppColors {
  // ── Background ────────────────────────────────────────────────────────────
  // Figma: Background/1 … Background/4

  /// Background/1 — pure white, card surface (#FFFFFF)
  static const Color background1 = Color(0xFFFFFFFF);

  /// Background/2 — light blue-grey, scaffold/page bg (#F4F9FD)
  static const Color background2 = Color(0xFFF4F9FD);

  /// Background/3 — light pinkish-white, alternate surface (#FAF6FA)
  static const Color background3 = Color(0xFFFAF6FA);

  /// Background/4 — cool light grey, subtle alternate (#F4F5F8)
  static const Color background4 = Color(0xFFF4F5F8);

  // ── Text ──────────────────────────────────────────────────────────────────
  // Figma: Text/1 … Text/6, Text/Placeholder, Text/White\Inverse,
  //        Text/Blue, Text/Link

  /// Text/1 — primary text, headings (#0A1629)
  static const Color text1 = Color(0xFF0A1629);

  /// Text/2 — secondary text, labels, section titles (#41414E)
  static const Color text2 = Color(0xFF41414E);

  /// Text/3 — tertiary text, supporting detail (#767676)
  static const Color text3 = Color(0xFF767676);

  /// Text/4 — inactive nav / de-emphasised (#6C6969)
  static const Color text4 = Color(0xFF6C6969);

  /// Text/5 — subtle grey, metadata (#7D8592)
  static const Color text5 = Color(0xFF7D8592);

  /// Text/6 — muted / placeholder, timestamps (#91929E)
  static const Color text6 = Color(0xFF91929E);

  /// Text/Placeholder — same value as Text/6 (#91929E)
  static const Color textPlaceholder = Color(0xFF91929E);

  /// Text/White\Inverse — white text on dark backgrounds (#FFFFFF)
  static const Color textWhiteInverse = Color(0xFFFFFFFF);

  /// Text/Blue — primary brand blue text, active states (#1F317F)
  static const Color textBlue = Color(0xFF1F317F);

  /// Text/Link — hyperlink / interactive text (#3F8CFF)
  static const Color textLink = Color(0xFF3F8CFF);

  // ── Border ────────────────────────────────────────────────────────────────
  // Figma: Border/1, Border/2

  /// Border/1 — default divider, card stroke (#E9EAEF)
  static const Color border1 = Color(0xFFE9EAEF);

  /// Border/2 — secondary / stronger border (#D1D2D9)
  static const Color border2 = Color(0xFFD1D2D9);

  // ── CTA ───────────────────────────────────────────────────────────────────
  // Figma: CTA/1

  /// CTA/1 — primary call-to-action, same as brand blue (#1F317F)
  static const Color cta1 = Color(0xFF1F317F);

  // ── Brand ─────────────────────────────────────────────────────────────────
  // From JM-Matrix home screen design system notes

  /// Primary/Blue — core brand blue, FAB, badges, active nav (#1F317F)
  static const Color primaryBlue = Color(0xFF1F317F);

  /// Primary/Dark — deepest navy, dark-mode text base, brand identity root (#0F172A)
  /// Figma token: "Primary/Dark" — distinct from darkNavy (#0F1E4A)
  static const Color primaryDark = Color(0xFF0F172A);

  /// Dark navy — header background, splash screen (#0F1E4A)
  static const Color darkNavy = Color(0xFF0F1E4A);

  /// Accent blue — FAB gradient end, intense highlights (#3858E5)
  static const Color accentBlue = Color(0xFF3858E5);

  /// Blue/100 — light blue tint, avatar bg, tag badge bg (#DBEAFE)
  static const Color blue100 = Color(0xFFDBEAFE);

  /// Background/Blue — blue-tinted light screen background, used on login flow (#F0F2FF)
  /// Figma token: "Background/4" on the login screens (distinct from backgroundLight #F4F9FD)
  static const Color backgroundBlue = Color(0xFFF0F2FF);

  /// Accent/2 — pin/OTP input box border, secondary inactive border (#D2D5DF)
  /// Figma token: "Accent/2" — used on MPIN and OTP input cell borders (≈ borderSecondary but blue-tinted)
  static const Color accent2 = Color(0xFFD2D5DF);

  /// Accent/3 — disabled border, icon and text colour (#B4B9C9)
  /// Figma token: "Accent/3" — appears on inactive/disabled input and icon states
  static const Color disabled = Color(0xFFB4B9C9);

  // ── Feedback ──────────────────────────────────────────────────────────────

  /// Red/100 — error, high-priority indicator (#DA251D)
  static const Color red100 = Color(0xFFDA251D);

  /// Warning — medium-priority, warm orange (#E8822B)
  static const Color warning = Color(0xFFE8822B);

  // ── Semantic aliases ──────────────────────────────────────────────────────
  // Shorthand names used throughout widget code.

  static const Color surface          = background1;
  static const Color backgroundLight  = background2;
  static const Color textPrimary      = text1;
  static const Color textSecondary    = text2;
  static const Color textTertiary     = text3;
  static const Color textInactiveNav  = text4;
  static const Color textMuted        = text6;
  static const Color border           = border1;
  static const Color borderSecondary  = border2;
  static const Color blueLight        = blue100;
  static const Color error            = red100;

  // ── Gradients ─────────────────────────────────────────────────────────────

  /// FAB gradient — primaryBlue → accentBlue (top to bottom)
  static const LinearGradient fabGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryBlue, accentBlue],
  );

  /// Header accent gradient — used for decorative pill / accent elements
  static const LinearGradient headerAccentGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryBlue, accentBlue],
  );

  // ── Shadows ───────────────────────────────────────────────────────────────

  /// shadow/sm — subtle card elevation shadow
  /// Figma token: offset (0, 1), blur 2, spread 0, color #0000000D (~5% black)
  static const BoxShadow shadowSm = BoxShadow(
    color: Color(0x0D000000),
    offset: Offset(0, 1),
    blurRadius: 2,
  );

  /// shadow/md — medium card / panel shadow
  /// Offset (0, 4), blur 8, spread 0, color #0000001A (~10% black)
  static const BoxShadow shadowMd = BoxShadow(
    color: Color(0x1A000000),
    offset: Offset(0, 4),
    blurRadius: 8,
  );
}
