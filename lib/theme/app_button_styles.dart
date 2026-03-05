import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Button design tokens sourced from the CRM-Designs Figma "Buttons"
/// component sheet (node 66:1799).
///
/// ─── Figma taxonomy ─────────────────────────────────────────────────────────
///  Type  : Default | Rounded | Icon Only
///  Style : Primary | Secondary | Tertiary | Inline | Warning | Red-Light
///  Size  : Large (48px) | Medium (40px) | Small (36px) | X-Small (32px)
///  State : Default | Hover | Focus/Active | Disabled
/// ────────────────────────────────────────────────────────────────────────────
abstract final class AppButtonStyles {
  // ── Size tokens ────────────────────────────────────────────────────────────

  /// Figma "Large – 48px"
  static const _sizeLarge = _BtnSize(height: 48, hPad: 24, fontSize: 14, iconSize: 18);

  /// Figma "Medium – 40px"
  static const _sizeMedium = _BtnSize(height: 40, hPad: 20, fontSize: 14, iconSize: 16);

  /// Figma "Small – 36px"
  static const _sizeSmall = _BtnSize(height: 36, hPad: 16, fontSize: 13, iconSize: 16);

  /// Figma "X-Small – 32px"
  static const _sizeXSmall = _BtnSize(height: 32, hPad: 12, fontSize: 12, iconSize: 14);

  // ── Shape tokens ───────────────────────────────────────────────────────────

  /// Figma "Type=Default" — 8px corner radius
  static const double _radiusDefault = 8;

  /// Figma "Type=Rounded" — full pill
  static const double _radiusRounded = 100;

  // ── Primary ────────────────────────────────────────────────────────────────
  // Filled navy blue (#1F317F), white text/icons.

  static ButtonStyle primaryLarge({bool rounded = false}) =>
      _build(_sizeLarge, _PrimaryColors(), rounded: rounded);

  static ButtonStyle primaryMedium({bool rounded = false}) =>
      _build(_sizeMedium, _PrimaryColors(), rounded: rounded);

  static ButtonStyle primarySmall({bool rounded = false}) =>
      _build(_sizeSmall, _PrimaryColors(), rounded: rounded);

  static ButtonStyle primaryXSmall({bool rounded = false}) =>
      _build(_sizeXSmall, _PrimaryColors(), rounded: rounded);

  // ── Secondary ──────────────────────────────────────────────────────────────
  // Outlined (#1F317F border), #1F317F text, transparent background.

  static ButtonStyle secondaryLarge({bool rounded = false}) =>
      _build(_sizeLarge, _SecondaryColors(), rounded: rounded);

  static ButtonStyle secondaryMedium({bool rounded = false}) =>
      _build(_sizeMedium, _SecondaryColors(), rounded: rounded);

  static ButtonStyle secondarySmall({bool rounded = false}) =>
      _build(_sizeSmall, _SecondaryColors(), rounded: rounded);

  static ButtonStyle secondaryXSmall({bool rounded = false}) =>
      _build(_sizeXSmall, _SecondaryColors(), rounded: rounded);

  // ── Tertiary ───────────────────────────────────────────────────────────────
  // No border, no fill — text-only, primary blue label.

  static ButtonStyle tertiaryLarge({bool rounded = false}) =>
      _build(_sizeLarge, _TertiaryColors(), rounded: rounded);

  static ButtonStyle tertiaryMedium({bool rounded = false}) =>
      _build(_sizeMedium, _TertiaryColors(), rounded: rounded);

  static ButtonStyle tertiarySmall({bool rounded = false}) =>
      _build(_sizeSmall, _TertiaryColors(), rounded: rounded);

  static ButtonStyle tertiaryXSmall({bool rounded = false}) =>
      _build(_sizeXSmall, _TertiaryColors(), rounded: rounded);

  // ── Inline ─────────────────────────────────────────────────────────────────
  // Subtle — light blue fill (#DBEAFE), primary blue text.

  static ButtonStyle inlineLarge({bool rounded = false}) =>
      _build(_sizeLarge, _InlineColors(), rounded: rounded);

  static ButtonStyle inlineMedium({bool rounded = false}) =>
      _build(_sizeMedium, _InlineColors(), rounded: rounded);

  static ButtonStyle inlineSmall({bool rounded = false}) =>
      _build(_sizeSmall, _InlineColors(), rounded: rounded);

  static ButtonStyle inlineXSmall({bool rounded = false}) =>
      _build(_sizeXSmall, _InlineColors(), rounded: rounded);

  // ── Warning ────────────────────────────────────────────────────────────────
  // Filled red (#DA251D), white text — destructive / high-urgency actions.

  static ButtonStyle warningLarge({bool rounded = false}) =>
      _build(_sizeLarge, _WarningColors(), rounded: rounded);

  static ButtonStyle warningMedium({bool rounded = false}) =>
      _build(_sizeMedium, _WarningColors(), rounded: rounded);

  static ButtonStyle warningSmall({bool rounded = false}) =>
      _build(_sizeSmall, _WarningColors(), rounded: rounded);

  static ButtonStyle warningXSmall({bool rounded = false}) =>
      _build(_sizeXSmall, _WarningColors(), rounded: rounded);

  // ── Red-Light ──────────────────────────────────────────────────────────────
  // Light red fill, red text — softer destructive variant.

  static ButtonStyle redLightLarge({bool rounded = false}) =>
      _build(_sizeLarge, _RedLightColors(), rounded: rounded);

  static ButtonStyle redLightMedium({bool rounded = false}) =>
      _build(_sizeMedium, _RedLightColors(), rounded: rounded);

  static ButtonStyle redLightSmall({bool rounded = false}) =>
      _build(_sizeSmall, _RedLightColors(), rounded: rounded);

  static ButtonStyle redLightXSmall({bool rounded = false}) =>
      _build(_sizeXSmall, _RedLightColors(), rounded: rounded);

  // ── Icon-Only ──────────────────────────────────────────────────────────────
  // Square button, same colour rules as the named styles above.

  static ButtonStyle iconOnlyPrimary({AppBtnSize size = AppBtnSize.large}) =>
      _buildIconOnly(_sizeForEnum(size), _PrimaryColors());

  static ButtonStyle iconOnlySecondary({AppBtnSize size = AppBtnSize.large}) =>
      _buildIconOnly(_sizeForEnum(size), _SecondaryColors());

  static ButtonStyle iconOnlyWarning({AppBtnSize size = AppBtnSize.large}) =>
      _buildIconOnly(_sizeForEnum(size), _WarningColors());

  static ButtonStyle iconOnlyRedLight({AppBtnSize size = AppBtnSize.large}) =>
      _buildIconOnly(_sizeForEnum(size), _RedLightColors());

  // ── Helpers ────────────────────────────────────────────────────────────────

  static _BtnSize _sizeForEnum(AppBtnSize s) => switch (s) {
        AppBtnSize.large  => _sizeLarge,
        AppBtnSize.medium => _sizeMedium,
        AppBtnSize.small  => _sizeSmall,
        AppBtnSize.xSmall => _sizeXSmall,
      };

  static ButtonStyle _build(
    _BtnSize size,
    _BtnColors colors, {
    bool rounded = false,
  }) {
    final radius = rounded ? _radiusRounded : _radiusDefault;
    return ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(0, size.height.toDouble())),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: size.hPad.toDouble()),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: colors.border,
        ),
      ),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return colors.bgDisabled;
        if (states.contains(WidgetState.pressed)) return colors.bgPressed;
        if (states.contains(WidgetState.hovered)) return colors.bgHover;
        return colors.bg;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return colors.fgDisabled;
        return colors.fg;
      }),
      overlayColor: WidgetStatePropertyAll(colors.overlay),
      textStyle: WidgetStatePropertyAll(TextStyle(
        fontSize: size.fontSize.toDouble(),
        fontWeight: FontWeight.w600,
      )),
      iconSize: WidgetStatePropertyAll(size.iconSize.toDouble()),
      elevation: const WidgetStatePropertyAll(0),
      animationDuration: const Duration(milliseconds: 150),
    );
  }

  static ButtonStyle _buildIconOnly(_BtnSize size, _BtnColors colors) {
    final dim = size.height.toDouble();
    return _build(size, colors).copyWith(
      minimumSize: WidgetStatePropertyAll(Size(dim, dim)),
      maximumSize: WidgetStatePropertyAll(Size(dim, dim)),
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radiusDefault),
          side: colors.border,
        ),
      ),
    );
  }
}

// ── Size record ───────────────────────────────────────────────────────────────

class _BtnSize {
  final int height, hPad, fontSize, iconSize;
  const _BtnSize({
    required this.height,
    required this.hPad,
    required this.fontSize,
    required this.iconSize,
  });
}

// ── Colour specs per style ────────────────────────────────────────────────────

abstract class _BtnColors {
  Color get bg;
  Color get bgHover;
  Color get bgPressed;
  Color get bgDisabled;
  Color get fg;
  Color get fgDisabled;
  Color get overlay;
  BorderSide get border;
}

/// Primary — filled navy
class _PrimaryColors extends _BtnColors {
  @override Color get bg         => AppColors.primaryBlue;
  @override Color get bgHover    => const Color(0xFF263F9E);
  @override Color get bgPressed  => const Color(0xFF162866);
  @override Color get bgDisabled => AppColors.border1;
  @override Color get fg         => Colors.white;
  @override Color get fgDisabled => AppColors.textMuted;
  @override Color get overlay    => Colors.white.withValues(alpha: 0.08);
  @override BorderSide get border => BorderSide.none;
}

/// Secondary — outlined navy
class _SecondaryColors extends _BtnColors {
  @override Color get bg         => Colors.transparent;
  @override Color get bgHover    => AppColors.blueLight;
  @override Color get bgPressed  => AppColors.blueLight;
  @override Color get bgDisabled => Colors.transparent;
  @override Color get fg         => AppColors.primaryBlue;
  @override Color get fgDisabled => AppColors.textMuted;
  @override Color get overlay    => AppColors.primaryBlue.withValues(alpha: 0.06);
  @override BorderSide get border =>
      const BorderSide(color: AppColors.primaryBlue);
}

/// Tertiary — text only
class _TertiaryColors extends _BtnColors {
  @override Color get bg         => Colors.transparent;
  @override Color get bgHover    => AppColors.blueLight;
  @override Color get bgPressed  => AppColors.blueLight;
  @override Color get bgDisabled => Colors.transparent;
  @override Color get fg         => AppColors.primaryBlue;
  @override Color get fgDisabled => AppColors.textMuted;
  @override Color get overlay    => AppColors.primaryBlue.withValues(alpha: 0.06);
  @override BorderSide get border => BorderSide.none;
}

/// Inline — light blue fill
class _InlineColors extends _BtnColors {
  @override Color get bg         => AppColors.blueLight;
  @override Color get bgHover    => const Color(0xFFC3DAFD);
  @override Color get bgPressed  => const Color(0xFFAACBFC);
  @override Color get bgDisabled => AppColors.border1;
  @override Color get fg         => AppColors.primaryBlue;
  @override Color get fgDisabled => AppColors.textMuted;
  @override Color get overlay    => AppColors.primaryBlue.withValues(alpha: 0.06);
  @override BorderSide get border => BorderSide.none;
}

/// Warning — filled red
class _WarningColors extends _BtnColors {
  @override Color get bg         => AppColors.error;
  @override Color get bgHover    => const Color(0xFFB81E17);
  @override Color get bgPressed  => const Color(0xFF941812);
  @override Color get bgDisabled => AppColors.border1;
  @override Color get fg         => Colors.white;
  @override Color get fgDisabled => AppColors.textMuted;
  @override Color get overlay    => Colors.white.withValues(alpha: 0.08);
  @override BorderSide get border => BorderSide.none;
}

/// Red-Light — tinted red
class _RedLightColors extends _BtnColors {
  static const _bg = Color(0xFFFEE2E2);
  @override Color get bg         => _bg;
  @override Color get bgHover    => const Color(0xFFFECDCD);
  @override Color get bgPressed  => const Color(0xFFFDB8B8);
  @override Color get bgDisabled => AppColors.border1;
  @override Color get fg         => AppColors.error;
  @override Color get fgDisabled => AppColors.textMuted;
  @override Color get overlay    => AppColors.error.withValues(alpha: 0.06);
  @override BorderSide get border => BorderSide.none;
}

// ── Public size enum ──────────────────────────────────────────────────────────

enum AppBtnSize { large, medium, small, xSmall }
