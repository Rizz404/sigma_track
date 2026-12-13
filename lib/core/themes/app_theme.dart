import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sigma_track/core/themes/app_colors.dart';

/// Material 3 themes for the "Waybill & Asset Label" world.
///
/// Archivo for UI text, B612 Mono only for codes (see [AppTheme.code]). Both are
/// bundled under `google_fonts/`, so nothing is fetched at runtime.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => _lightTheme;
  static ThemeData get darkTheme => _darkTheme;

  static final ThemeData _lightTheme = _build(
    brightness: Brightness.light,
    c: AppColorsTheme.light(),
    s: AppColors.semantic,
  );
  static final ThemeData _darkTheme = _build(
    brightness: Brightness.dark,
    c: AppColorsTheme.dark(),
    s: AppColors.semanticDark,
  );

  /// Monospace style for asset tags, serials and location/category codes only.
  static TextStyle code({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w700,
    Color? color,
  }) => GoogleFonts.b612Mono(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    letterSpacing: fontSize * 0.02,
  );

  static const _radiusSm = BorderRadius.all(
    Radius.circular(AppColors.radiusSm),
  );
  static const _radiusMd = BorderRadius.all(
    Radius.circular(AppColors.radiusMd),
  );
  static const _radiusLg = BorderRadius.all(
    Radius.circular(AppColors.radiusLg),
  );

  static TextTheme _textTheme(AppColorsTheme c, TextTheme base) {
    TextStyle s(
      double size,
      FontWeight w,
      Color color, {
      double tracking = 0,
      double? height,
    }) => TextStyle(
      fontSize: size,
      fontWeight: w,
      color: color,
      letterSpacing: tracking,
      height: height,
    );
    // Headings track tight (-0.02em), body stays at 0.
    return GoogleFonts.archivoTextTheme(base).merge(
      TextTheme(
        displayLarge: s(
          48,
          FontWeight.w700,
          c.textPrimary,
          tracking: -0.96,
          height: 1.1,
        ),
        displayMedium: s(
          40,
          FontWeight.w700,
          c.textPrimary,
          tracking: -0.8,
          height: 1.1,
        ),
        displaySmall: s(
          34,
          FontWeight.w700,
          c.textPrimary,
          tracking: -0.68,
          height: 1.15,
        ),
        headlineLarge: s(
          30,
          FontWeight.w700,
          c.textPrimary,
          tracking: -0.6,
          height: 1.2,
        ),
        headlineMedium: s(
          26,
          FontWeight.w700,
          c.textPrimary,
          tracking: -0.52,
          height: 1.2,
        ),
        headlineSmall: s(
          22,
          FontWeight.w700,
          c.textPrimary,
          tracking: -0.44,
          height: 1.25,
        ),
        titleLarge: s(
          19,
          FontWeight.w600,
          c.textPrimary,
          tracking: -0.38,
          height: 1.3,
        ),
        titleMedium: s(16, FontWeight.w600, c.textPrimary, height: 1.35),
        titleSmall: s(14, FontWeight.w600, c.textSecondary, height: 1.35),
        bodyLarge: s(16, FontWeight.w400, c.textPrimary, height: 1.5),
        bodyMedium: s(15, FontWeight.w400, c.textPrimary, height: 1.5),
        bodySmall: s(13, FontWeight.w400, c.textSecondary, height: 1.45),
        labelLarge: s(14, FontWeight.w600, c.textPrimary, height: 1.3),
        labelMedium: s(12, FontWeight.w600, c.textSecondary, height: 1.3),
        labelSmall: s(11, FontWeight.w600, c.textTertiary, height: 1.3),
      ),
    );
  }

  static ThemeData _build({
    required Brightness brightness,
    required AppColorsTheme c,
    required SemanticColors s,
  }) {
    final isLight = brightness == Brightness.light;
    final base = ThemeData(brightness: brightness, useMaterial3: true);
    final text = _textTheme(c, base.textTheme);

    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.textOnPrimary,
      primaryContainer: c.primaryContainer,
      onPrimaryContainer: isLight ? AppColors.kraftInk : c.textPrimary,
      secondary: c.secondary,
      onSecondary: isLight ? AppColors.label : AppColors.ink,
      secondaryContainer: c.secondaryContainer,
      onSecondaryContainer: isLight ? AppColors.kraftInk : c.textPrimary,
      tertiary: c.accent,
      onTertiary: c.textOnAccent,
      tertiaryContainer: s.warningLight,
      onTertiaryContainer: s.warning,
      error: s.error,
      onError: isLight ? AppColors.label : AppColors.ink,
      errorContainer: s.errorLight,
      onErrorContainer: s.error,
      surface: c.surface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textSecondary,
      surfaceContainerLowest: c.surface,
      surfaceContainerLow: c.background,
      surfaceContainer: c.background,
      surfaceContainerHigh: c.surfaceVariant,
      surfaceContainerHighest: c.surfaceVariant,
      outline: c.borderHover,
      outlineVariant: c.border,
      shadow: AppColors.ink,
      scrim: c.scrim,
      inverseSurface: c.textPrimary,
      onInverseSurface: c.background,
      inversePrimary: c.accent,
      surfaceTint: Colors.transparent,
    );

    final inputBorder = OutlineInputBorder(
      borderRadius: _radiusMd,
      borderSide: BorderSide(color: c.borderHover),
    );

    final buttonShape = WidgetStateProperty.all(
      const RoundedRectangleBorder(borderRadius: _radiusMd),
    );

    return base.copyWith(
      colorScheme: scheme,
      primaryColor: c.primary,
      scaffoldBackgroundColor: c.background,
      canvasColor: c.background,
      dividerColor: c.divider,
      textTheme: text,
      primaryTextTheme: text,
      splashFactory: InkSparkle.splashFactory,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: isLight ? AppColors.stickerInk : AppColors.sticker,
        selectionColor: AppColors.sticker.withValues(alpha: 0.35),
        selectionHandleColor: AppColors.sticker,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: Border(bottom: BorderSide(color: c.border)),
        titleTextStyle: text.titleMedium,
        iconTheme: IconThemeData(color: c.textPrimary),
        actionsIconTheme: IconThemeData(color: c.textPrimary),
      ),

      // Bottom tabs: label surface, ink selected, kraft tint indicator.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.navBar,
        indicatorColor: c.primaryContainer,
        indicatorShape: const RoundedRectangleBorder(borderRadius: _radiusMd),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? c.navSelected
                : c.navUnselected,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 22,
            color: states.contains(WidgetState.selected)
                ? c.navSelected
                : c.navUnselected,
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: c.navBar,
        selectedItemColor: c.navSelected,
        unselectedItemColor: c.navUnselected,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // Drawer is the kraft rail, as on the web.
      drawerTheme: DrawerThemeData(
        backgroundColor: isLight ? AppColors.kraft200 : const Color(0xFF241F19),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(),
      ),

      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        textColor: c.textPrimary,
        iconColor: c.textSecondary,
        selectedColor: c.textPrimary,
        selectedTileColor: c.primaryContainer,
        titleTextStyle: text.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        subtitleTextStyle: text.bodySmall,
        shape: const RoundedRectangleBorder(borderRadius: _radiusMd),
        minVerticalPadding: 10,
      ),

      // Panels: label white, hairline rule, 8px corners, no shadow.
      cardTheme: CardThemeData(
        color: c.card,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: _radiusLg,
          side: BorderSide(color: c.border),
        ),
        margin: const EdgeInsets.symmetric(vertical: 6),
      ),

      // Filled = priority sticker with ink text (never white on orange).
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(0),
          shadowColor: WidgetStateProperty.all(Colors.transparent),
          shape: buttonShape,
          minimumSize: WidgetStateProperty.all(const Size(64, 48)),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 20),
          ),
          textStyle: WidgetStateProperty.all(text.labelLarge),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) return c.disabled;
            if (states.contains(WidgetState.pressed) ||
                states.contains(WidgetState.hovered)) {
              return c.accentHover;
            }
            return c.accent;
          }),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? c.textDisabled
                : c.textOnAccent,
          ),
          overlayColor: WidgetStateProperty.all(
            AppColors.ink.withValues(alpha: 0.06),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          shape: buttonShape,
          minimumSize: WidgetStateProperty.all(const Size(64, 48)),
          textStyle: WidgetStateProperty.all(text.labelLarge),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.disabled) ? c.disabled : c.accent,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? c.textDisabled
                : c.textOnAccent,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          shape: buttonShape,
          minimumSize: WidgetStateProperty.all(const Size(64, 48)),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 18),
          ),
          textStyle: WidgetStateProperty.all(text.labelLarge),
          backgroundColor: WidgetStateProperty.all(c.surface),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? c.textDisabled
                : c.textPrimary,
          ),
          side: WidgetStateProperty.resolveWith(
            (states) => BorderSide(
              color: states.contains(WidgetState.disabled)
                  ? c.border
                  : c.borderHover,
            ),
          ),
          overlayColor: WidgetStateProperty.all(c.hover),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          shape: buttonShape,
          minimumSize: WidgetStateProperty.all(const Size(48, 48)),
          textStyle: WidgetStateProperty.all(text.labelLarge),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? c.textDisabled
                : c.textPrimary,
          ),
          overlayColor: WidgetStateProperty.all(c.hover),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.accent,
        foregroundColor: c.textOnAccent,
        elevation: 2,
        focusElevation: 3,
        hoverElevation: 3,
        highlightElevation: 4,
        shape: const RoundedRectangleBorder(borderRadius: _radiusLg),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: c.textPrimary,
          disabledForegroundColor: c.textDisabled,
          highlightColor: c.hover,
          minimumSize: const Size(48, 48),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: c.textPrimary, width: 2),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: s.error),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: s.error, width: 2),
        ),
        disabledBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: c.border),
        ),
        hintStyle: text.bodyMedium?.copyWith(color: c.textTertiary),
        labelStyle: text.bodyMedium?.copyWith(color: c.textSecondary),
        floatingLabelStyle: text.bodyMedium?.copyWith(
          color: c.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        helperStyle: text.bodySmall,
        errorStyle: text.bodySmall?.copyWith(color: s.error),
        prefixIconColor: c.textTertiary,
        suffixIconColor: c.textTertiary,
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.textPrimary
              : Colors.transparent,
        ),
        checkColor: WidgetStateProperty.all(c.background),
        side: BorderSide(color: c.borderHover, width: 1.5),
        shape: const RoundedRectangleBorder(borderRadius: _radiusSm),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.textPrimary
              : c.borderHover,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.background
              : c.textTertiary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? s.success : c.border,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: c.textPrimary,
        inactiveTrackColor: c.border,
        thumbColor: c.textPrimary,
        overlayColor: c.focus,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: isLight ? AppColors.stickerInk : AppColors.sticker,
        linearTrackColor: c.border,
        circularTrackColor: Colors.transparent,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: c.textPrimary,
        unselectedLabelColor: c.textTertiary,
        dividerColor: c.border,
        labelStyle: text.labelLarge,
        unselectedLabelStyle: text.labelLarge?.copyWith(
          fontWeight: FontWeight.w500,
        ),
        indicatorSize: TabBarIndicatorSize.label,
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(color: AppColors.sticker, width: 3),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.surface,
        selectedColor: c.primaryContainer,
        disabledColor: c.disabled,
        side: BorderSide(color: c.border),
        labelStyle: text.labelMedium?.copyWith(color: c.textPrimary),
        secondaryLabelStyle: text.labelMedium?.copyWith(color: c.textPrimary),
        checkmarkColor: c.textPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        shape: const RoundedRectangleBorder(borderRadius: _radiusSm),
        brightness: brightness,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.modal,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shape: const RoundedRectangleBorder(borderRadius: _radiusLg),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium?.copyWith(color: c.textSecondary),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        modalBackgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        modalElevation: 0,
        showDragHandle: true,
        dragHandleColor: c.borderHover,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppColors.radiusLg * 1.5),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.textPrimary,
        contentTextStyle: text.bodyMedium?.copyWith(color: c.background),
        actionTextColor: AppColors.sticker,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: _radiusMd),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: c.tooltip, borderRadius: _radiusSm),
        textStyle: text.bodySmall?.copyWith(color: c.background),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: _radiusMd,
          side: BorderSide(color: c.border),
        ),
        textStyle: text.bodyMedium,
      ),
      dividerTheme: DividerThemeData(color: c.divider, thickness: 1, space: 1),
      bannerTheme: MaterialBannerThemeData(
        backgroundColor: s.warningLight,
        contentTextStyle: text.bodyMedium,
        padding: const EdgeInsets.all(16),
      ),
      dataTableTheme: DataTableThemeData(
        headingTextStyle: text.labelLarge,
        dataTextStyle: text.bodyMedium,
        columnSpacing: 20,
        horizontalMargin: 16,
        dividerThickness: 1,
      ),
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: Colors.transparent,
        collapsedBackgroundColor: Colors.transparent,
        textColor: c.textPrimary,
        collapsedTextColor: c.textPrimary,
        iconColor: c.textSecondary,
        collapsedIconColor: c.textSecondary,
        shape: const Border(),
        collapsedShape: const Border(),
        childrenPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        expandedAlignment: Alignment.centerLeft,
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: WidgetStateProperty.all(c.surface),
        surfaceTintColor: WidgetStateProperty.all(Colors.transparent),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        elevation: WidgetStateProperty.all(0),
        constraints: const BoxConstraints(minHeight: 48),
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 14),
        ),
        textStyle: WidgetStateProperty.all(text.bodyMedium),
        hintStyle: WidgetStateProperty.all(
          text.bodyMedium?.copyWith(color: c.textTertiary),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: _radiusMd,
            side: BorderSide(color: c.borderHover),
          ),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: c.surface,
          foregroundColor: c.textPrimary,
          selectedForegroundColor: c.textPrimary,
          selectedBackgroundColor: c.primaryContainer,
          side: BorderSide(color: c.borderHover),
          textStyle: text.labelLarge,
          shape: const RoundedRectangleBorder(borderRadius: _radiusMd),
        ),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: c.modal,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: _radiusLg),
        headerBackgroundColor: c.surfaceVariant,
        headerForegroundColor: c.textPrimary,
        todayBorder: BorderSide(color: c.textPrimary),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: c.modal,
        shape: const RoundedRectangleBorder(borderRadius: _radiusLg),
      ),
    );
  }

  static CupertinoThemeData get cupertinoLightTheme =>
      _cupertino(AppColorsTheme.light(), Brightness.light);
  static CupertinoThemeData get cupertinoDarkTheme =>
      _cupertino(AppColorsTheme.dark(), Brightness.dark);

  static CupertinoThemeData _cupertino(
    AppColorsTheme c,
    Brightness brightness,
  ) {
    return CupertinoThemeData(
      brightness: brightness,
      primaryColor: c.textPrimary,
      scaffoldBackgroundColor: c.background,
      barBackgroundColor: c.background,
      primaryContrastingColor: c.textOnPrimary,
      textTheme: CupertinoTextThemeData(
        textStyle: GoogleFonts.archivo(color: c.textPrimary, fontSize: 16),
        actionTextStyle: GoogleFonts.archivo(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: c.textPrimary,
        ),
        navTitleTextStyle: GoogleFonts.archivo(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: c.textPrimary,
        ),
        navLargeTitleTextStyle: GoogleFonts.archivo(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.64,
          color: c.textPrimary,
        ),
      ),
    );
  }
}
