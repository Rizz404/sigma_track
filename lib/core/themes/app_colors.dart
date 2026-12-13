import 'package:flutter/material.dart';

/// "Waybill & Asset Label" palette, shared with inventory-web (`src/index.css`).
///
/// Thermal-label paper and ink as the base, kraft cardboard as the second
/// neutral layer, priority-sticker orange for attention and the primary action,
/// ledger green for OK/active. Orange is never a text color on paper: use
/// [SemanticColors.warning] (sticker ink) for orange text.
class AppColors {
  AppColors._();

  static const LightColors light = LightColors._();
  static const DarkColors dark = DarkColors._();

  static const SemanticColors semantic = SemanticColors.light;
  static const SemanticColors semanticDark = SemanticColors.dark;

  // * Raw label palette (same values as the web tokens)
  static const Color paper = Color(0xFFF7F7F4);
  static const Color label = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF151515);
  static const Color ink2 = Color(0xFF4A4843); // 8.6:1 on paper
  static const Color ink3 = Color(0xFF6B6860); // 5.3:1 on paper
  static const Color rule = Color(0xFFDCDAD3);
  static const Color ruleStrong = Color(0xFFB9B6AC);
  static const Color kraft = Color(0xFF8A6A48);
  static const Color kraft100 = Color(0xFFEFE6D6);
  static const Color kraft200 = Color(0xFFE2D3B8);
  static const Color kraft300 = Color(0xFFCDB690);
  static const Color kraftInk = Color(0xFF3D2E1E);
  static const Color sticker = Color(0xFFFF5A1F);
  static const Color stickerHover = Color(0xFFF04A0F);
  static const Color stickerInk = Color(0xFFB0380B); // orange as text, 5.2:1
  static const Color stickerTint = Color(0xFFFFE7DC);
  static const Color ledger = Color(0xFF1F6F5C);
  static const Color ledgerTint = Color(0xFFDCEFE8);
  static const Color danger = Color(0xFFB42318);
  static const Color dangerTint = Color(0xFFFDE8E6);

  static const double radiusSm = 3;
  static const double radiusMd = 5;
  static const double radiusLg = 8;
}

/// Light theme: paper surfaces, ink text.
class LightColors {
  const LightColors._();

  final Color background = AppColors.paper;
  final Color surface = AppColors.label;
  final Color surfaceVariant = AppColors.kraft100;

  // Primary is ink: links, focus, selection and icons read as printed ink.
  final Color primary = AppColors.ink;
  final Color primaryContainer = AppColors.kraft100;
  final Color secondary = AppColors.kraft;
  final Color secondaryContainer = AppColors.kraft200;

  // Accent is the priority sticker: primary action and attention.
  final Color accent = AppColors.sticker;
  final Color accentHover = AppColors.stickerHover;
  final Color accentPressed = AppColors.stickerHover;

  final Color textPrimary = AppColors.ink;
  final Color textSecondary = AppColors.ink2;
  final Color textTertiary = AppColors.ink3;
  final Color textDisabled = AppColors.ruleStrong;
  final Color textOnPrimary = AppColors.paper;
  final Color textOnAccent = AppColors.ink;

  final Color border = AppColors.rule;
  final Color borderHover = AppColors.ruleStrong;
  final Color divider = AppColors.rule;

  final Color hover = AppColors.kraft100;
  final Color pressed = AppColors.kraft200;
  final Color focus = const Color(0x1F151515);
  final Color disabled = const Color(0xFFEDEBE5);

  final Color card = AppColors.label;
  final Color modal = AppColors.label;
  final Color tooltip = AppColors.ink;

  final Color navBar = AppColors.label;
  final Color navSelected = AppColors.ink;
  final Color navUnselected = AppColors.ink3;

  final Color overlay = const Color(0x80151515);
  final Color scrim = const Color(0x4D151515);
}

/// Dark theme: the same label world under low light (charcoal stock, paper ink).
class DarkColors {
  const DarkColors._();

  final Color background = const Color(0xFF161513);
  final Color surface = const Color(0xFF201F1C);
  final Color surfaceVariant = const Color(0xFF2B2722);

  final Color primary = const Color(0xFFF2F1EC);
  final Color primaryContainer = const Color(0xFF3A2F22);
  final Color secondary = AppColors.kraft300;
  final Color secondaryContainer = const Color(0xFF4A3B2A);

  final Color accent = AppColors.sticker;
  final Color accentHover = const Color(0xFFFF7440);
  final Color accentPressed = AppColors.stickerHover;

  final Color textPrimary = const Color(0xFFF2F1EC);
  final Color textSecondary = const Color(0xFFC9C6BD);
  final Color textTertiary = const Color(0xFF9E9A90);
  final Color textDisabled = const Color(0xFF5C5952);
  final Color textOnPrimary = AppColors.ink;
  final Color textOnAccent = AppColors.ink;

  final Color border = const Color(0xFF3A3833);
  final Color borderHover = const Color(0xFF58554D);
  final Color divider = const Color(0xFF2E2C28);

  final Color hover = const Color(0xFF2B2722);
  final Color pressed = const Color(0xFF3A2F22);
  final Color focus = const Color(0x1FF2F1EC);
  final Color disabled = const Color(0xFF2A2926);

  final Color card = const Color(0xFF201F1C);
  final Color modal = const Color(0xFF26241F);
  final Color tooltip = const Color(0xFFF2F1EC);

  final Color navBar = const Color(0xFF201F1C);
  final Color navSelected = const Color(0xFFF2F1EC);
  final Color navUnselected = const Color(0xFF9E9A90);

  final Color overlay = const Color(0xB3000000);
  final Color scrim = const Color(0x80000000);
}

/// Status colors. `success` = ledger green, `warning` = sticker ink (orange that
/// reads as text), `error` = danger, `info` = kraft. `*Light` are the chip tints.
class SemanticColors {
  const SemanticColors._({
    required this.success,
    required this.successLight,
    required this.successDark,
    required this.warning,
    required this.warningLight,
    required this.warningDark,
    required this.error,
    required this.errorLight,
    required this.errorDark,
    required this.info,
    required this.infoLight,
    required this.infoDark,
  });

  final Color success;
  final Color successLight;
  final Color successDark;
  final Color warning;
  final Color warningLight;
  final Color warningDark;
  final Color error;
  final Color errorLight;
  final Color errorDark;
  final Color info;
  final Color infoLight;
  final Color infoDark;

  static const light = SemanticColors._(
    success: AppColors.ledger,
    successLight: AppColors.ledgerTint,
    successDark: Color(0xFF17574A),
    warning: AppColors.stickerInk,
    warningLight: AppColors.stickerTint,
    warningDark: Color(0xFF8F2D08),
    error: AppColors.danger,
    errorLight: AppColors.dangerTint,
    errorDark: Color(0xFF8F1C13),
    info: AppColors.kraft,
    infoLight: AppColors.kraft100,
    infoDark: AppColors.kraftInk,
  );

  static const dark = SemanticColors._(
    success: Color(0xFF6CC3A9),
    successLight: Color(0xFF173A31),
    successDark: Color(0xFF9AD8C5),
    warning: Color(0xFFFF8A5C),
    warningLight: Color(0xFF45200F),
    warningDark: Color(0xFFFFB08F),
    error: Color(0xFFF2766B),
    errorLight: Color(0xFF461A16),
    errorDark: Color(0xFFF7A49C),
    info: AppColors.kraft300,
    infoLight: Color(0xFF3A2F22),
    infoDark: AppColors.kraft100,
  );
}

/// Theme-aware color wrapper (accessed through `context.colors`).
class AppColorsTheme {
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color primary;
  final Color primaryContainer;
  final Color secondary;
  final Color secondaryContainer;
  final Color accent;
  final Color accentHover;
  final Color accentPressed;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color textOnPrimary;
  final Color textOnAccent;
  final Color border;
  final Color borderHover;
  final Color divider;
  final Color hover;
  final Color pressed;
  final Color focus;
  final Color disabled;
  final Color card;
  final Color modal;
  final Color tooltip;
  final Color navBar;
  final Color navSelected;
  final Color navUnselected;
  final Color overlay;
  final Color scrim;

  const AppColorsTheme._({
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.primary,
    required this.primaryContainer,
    required this.secondary,
    required this.secondaryContainer,
    required this.accent,
    required this.accentHover,
    required this.accentPressed,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textOnPrimary,
    required this.textOnAccent,
    required this.border,
    required this.borderHover,
    required this.divider,
    required this.hover,
    required this.pressed,
    required this.focus,
    required this.disabled,
    required this.card,
    required this.modal,
    required this.tooltip,
    required this.navBar,
    required this.navSelected,
    required this.navUnselected,
    required this.overlay,
    required this.scrim,
  });

  static final AppColorsTheme _light = () {
    const c = AppColors.light;
    return AppColorsTheme._(
      background: c.background,
      surface: c.surface,
      surfaceVariant: c.surfaceVariant,
      primary: c.primary,
      primaryContainer: c.primaryContainer,
      secondary: c.secondary,
      secondaryContainer: c.secondaryContainer,
      accent: c.accent,
      accentHover: c.accentHover,
      accentPressed: c.accentPressed,
      textPrimary: c.textPrimary,
      textSecondary: c.textSecondary,
      textTertiary: c.textTertiary,
      textDisabled: c.textDisabled,
      textOnPrimary: c.textOnPrimary,
      textOnAccent: c.textOnAccent,
      border: c.border,
      borderHover: c.borderHover,
      divider: c.divider,
      hover: c.hover,
      pressed: c.pressed,
      focus: c.focus,
      disabled: c.disabled,
      card: c.card,
      modal: c.modal,
      tooltip: c.tooltip,
      navBar: c.navBar,
      navSelected: c.navSelected,
      navUnselected: c.navUnselected,
      overlay: c.overlay,
      scrim: c.scrim,
    );
  }();

  static final AppColorsTheme _dark = () {
    const c = AppColors.dark;
    return AppColorsTheme._(
      background: c.background,
      surface: c.surface,
      surfaceVariant: c.surfaceVariant,
      primary: c.primary,
      primaryContainer: c.primaryContainer,
      secondary: c.secondary,
      secondaryContainer: c.secondaryContainer,
      accent: c.accent,
      accentHover: c.accentHover,
      accentPressed: c.accentPressed,
      textPrimary: c.textPrimary,
      textSecondary: c.textSecondary,
      textTertiary: c.textTertiary,
      textDisabled: c.textDisabled,
      textOnPrimary: c.textOnPrimary,
      textOnAccent: c.textOnAccent,
      border: c.border,
      borderHover: c.borderHover,
      divider: c.divider,
      hover: c.hover,
      pressed: c.pressed,
      focus: c.focus,
      disabled: c.disabled,
      card: c.card,
      modal: c.modal,
      tooltip: c.tooltip,
      navBar: c.navBar,
      navSelected: c.navSelected,
      navUnselected: c.navUnselected,
      overlay: c.overlay,
      scrim: c.scrim,
    );
  }();

  factory AppColorsTheme.light() => _light;
  factory AppColorsTheme.dark() => _dark;
}
