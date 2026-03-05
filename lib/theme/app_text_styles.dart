import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Named text styles derived from the JM-Matrix Figma design.
/// Font family: Roboto (system default on Android; specify via google_fonts if needed).
abstract final class AppTextStyles {
  // ── Login / Auth flow ─────────────────────────────────────────────────────
  // Styles specific to the dark-header login and onboarding screens.

  /// Hero screen title — shown on dark navy header (#22px, bold, white)
  /// Login flow: "Welcome to Matrix!", "Secure & Reliable Finance Dashboard"
  static const TextStyle heroTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: -0.3,
    height: 1.3,
  );

  /// Hero screen subtitle — supporting copy on dark header (13px, white 60%)
  static const TextStyle heroSubtitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: Color(0x99FFFFFF), // white @ 60%
  );

  /// In-content section title — "Login Using", "Enter OTP", "Set MPIN" (20px, bold, brand blue)
  static const TextStyle screenSectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryBlue,
  );

  /// PIN / OTP digit — visible numeral inside input box (18px, bold, brand blue)
  static const TextStyle pinDigit = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryBlue,
  );

  /// Inline link with underline — "Trouble Signing in?", edit-icon tap targets (13px, medium, brand blue)
  static const TextStyle inlineLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryBlue,
    decoration: TextDecoration.underline,
  );

  /// Body copy on login screens — supporting text below section title (14px, regular, primaryDark @ 70%)
  /// Figma: `text-[#0e1628] opacity-70 text-[14px] leading-[1.5]`
  static const TextStyle loginBody = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Color(0xB30F172A), // primaryDark @ ~70%
    height: 1.5,
  );

  // ── Headings ──────────────────────────────────────────────────────────────

  /// Section headings — "Tasks", "Meetings" (18px, bold)
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
  );

  /// Screen greeting — "Welcome!" (18px, semibold, white)
  static const TextStyle greeting = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.036,
  );

  // ── Body ──────────────────────────────────────────────────────────────────

  /// List item primary — task names, meeting names (16px, semibold)
  static const TextStyle listItemTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.015625,
  );

  /// Meeting name (16px, medium)
  static const TextStyle meetingName = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.015625,
  );

  /// Supporting detail — location, video type (14px, regular)
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    height: 0.982,
  );

  /// "Show all" links (14px, bold, primary blue)
  static const TextStyle linkBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryBlue,
  );

  // ── Caption / Labels ──────────────────────────────────────────────────────

  /// Timestamps, sub-labels (13px, regular, muted)
  static const TextStyle caption = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
    height: 1.058,
  );

  /// Quick-action tile labels (13px, regular, secondary)
  static const TextStyle tileLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  /// Badge numbers, nav labels, misc small labels (12px, medium)
  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.25,
  );

  /// White badge text (12px, medium, white)
  static const TextStyle badgeWhite = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: Colors.white,
    height: 1.25,
  );

  /// Secondary badge / bordered badge text (12px, medium, secondary)
  static const TextStyle badgeSecondary = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    height: 1.25,
  );

  // ── Week selector ─────────────────────────────────────────────────────────

  /// Active day label (14px, semibold, white)
  static const TextStyle weekDayActive = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  /// Inactive day label (14px, regular, white 60 %)
  static const TextStyle weekDayInactive = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Color(0x99FFFFFF), // white @ 60 %
  );

  // ── Avatar / initials ─────────────────────────────────────────────────────

  /// User initials inside avatar circle (14px, semibold, primary blue)
  static const TextStyle avatarInitials = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryBlue,
  );

  // ── Navigation ────────────────────────────────────────────────────────────

  /// Bottom nav label — active (12px, medium, primary blue)
  static const TextStyle navLabelActive = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryBlue,
  );

  /// Bottom nav label — inactive (12px, medium, grey)
  static const TextStyle navLabelInactive = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textInactiveNav,
  );

  // ── Meeting micro-tags ────────────────────────────────────────────────────

  /// Tag badge text — "H", "UHNI", "Retail" (10px, medium, primary blue)
  static const TextStyle tag = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryBlue,
    height: 1.5,
  );

  // ── Date chip ────────────────────────────────────────────────────────────

  /// Day number inside date chip (≈15.75px, semibold)
  static const TextStyle dateDay = TextStyle(
    fontSize: 15.75,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  /// Month label below chip (12px, regular, muted)
  static const TextStyle dateMonth = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );
}
