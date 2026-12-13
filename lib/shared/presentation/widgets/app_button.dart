import 'package:flutter/material.dart';
import 'package:sigma_track/core/extensions/theme_extension.dart';
import 'package:sigma_track/core/themes/app_colors.dart';
import 'package:sigma_track/shared/presentation/widgets/app_text.dart';

enum AppButtonVariant { filled, outlined, text }

enum AppButtonColor { primary, secondary, success, error, warning, neutral }

enum AppButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final AppButtonColor color;
  final AppButtonSize size;
  final bool isFullWidth;
  final Widget? leadingIcon;
  final Widget? trailingIcon;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.filled,
    this.color = AppButtonColor.primary,
    this.size = AppButtonSize.medium,
    this.isFullWidth = true,
    this.leadingIcon,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    ({Color backgroundColor, Color foregroundColor, BorderSide? side})
    _getColorProps() {
      // * Label palette: sticker orange carries ink text, never white.
      // * `ink` is the outline/text color used when the button is not filled.
      final colorMap = {
        AppButtonColor.primary: (
          bg: context.colors.accent,
          fg: context.colors.textOnAccent,
          ink: context.colors.textPrimary,
        ),
        AppButtonColor.secondary: (
          bg: context.colors.textPrimary,
          fg: context.colors.background,
          ink: context.colors.textPrimary,
        ),
        AppButtonColor.success: (
          bg: context.semantic.success,
          fg: context.isDarkMode ? context.colors.textOnAccent : Colors.white,
          ink: context.semantic.success,
        ),
        AppButtonColor.error: (
          bg: theme.colorScheme.error,
          fg: theme.colorScheme.onError,
          ink: theme.colorScheme.error,
        ),
        AppButtonColor.warning: (
          bg: context.semantic.warningLight,
          fg: context.semantic.warning,
          ink: context.semantic.warning,
        ),
        AppButtonColor.neutral: (
          bg: context.colors.surface,
          fg: context.colors.textPrimary,
          ink: context.colors.textPrimary,
        ),
      };

      final selectedColorSet = colorMap[color]!;

      switch (variant) {
        case AppButtonVariant.filled:
          return (
            backgroundColor: selectedColorSet.bg,
            foregroundColor: selectedColorSet.fg,
            side: color == AppButtonColor.neutral
                ? BorderSide(color: context.colors.borderHover)
                : null,
          );
        case AppButtonVariant.outlined:
          return (
            backgroundColor: context.colors.surface,
            foregroundColor: selectedColorSet.ink,
            side: BorderSide(
              color:
                  color == AppButtonColor.primary ||
                      color == AppButtonColor.neutral
                  ? context.colors.borderHover
                  : selectedColorSet.ink,
            ),
          );
        case AppButtonVariant.text:
          return (
            backgroundColor: Colors.transparent,
            foregroundColor: selectedColorSet.ink,
            side: null,
          );
      }
    }

    ({EdgeInsetsGeometry padding, TextStyle? textStyle, double height})
    _getSizingProps() {
      switch (size) {
        case AppButtonSize.small:
          return (
            padding: const EdgeInsets.symmetric(horizontal: 14),
            textStyle: theme.textTheme.labelLarge,
            height: 40,
          );
        case AppButtonSize.large:
          return (
            padding: const EdgeInsets.symmetric(horizontal: 24),
            textStyle: theme.textTheme.titleMedium,
            height: 56,
          );
        case AppButtonSize.medium:
          return (
            padding: const EdgeInsets.symmetric(horizontal: 18),
            textStyle: theme.textTheme.labelLarge,
            height: 48,
          );
      }
    }

    final colorProps = _getColorProps();
    final sizingProps = _getSizingProps();

    // Progress indicator color should always contrast with background
    final progressIndicatorColor = variant == AppButtonVariant.filled
        ? colorProps.foregroundColor
        : colorProps.backgroundColor;

    final buttonContent = isLoading
        ? SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: progressIndicatorColor,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) ...[
                IconTheme(
                  data: IconThemeData(
                    color: colorProps.foregroundColor,
                    size: 20,
                  ),
                  child: leadingIcon!,
                ),
                const SizedBox(width: 8),
              ],
              AppText(
                text,
                color: colorProps.foregroundColor,
                fontWeight: FontWeight.w600,
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                IconTheme(
                  data: IconThemeData(
                    color: colorProps.foregroundColor,
                    size: 20,
                  ),
                  child: trailingIcon!,
                ),
              ],
            ],
          );

    final baseStyle = ButtonStyle(
      padding: WidgetStateProperty.all(sizingProps.padding),
      textStyle: WidgetStateProperty.all(sizingProps.textStyle),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled) &&
            variant == AppButtonVariant.filled) {
          return context.colors.disabled;
        }
        if (states.contains(WidgetState.pressed) &&
            variant == AppButtonVariant.filled &&
            color == AppButtonColor.primary) {
          return context.colors.accentHover;
        }
        return colorProps.backgroundColor;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return context.colors.textDisabled;
        }
        return colorProps.foregroundColor;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled) && colorProps.side != null) {
          return BorderSide(color: context.colors.border);
        }
        return colorProps.side;
      }),
      minimumSize: isFullWidth
          ? WidgetStateProperty.all(Size.fromHeight(sizingProps.height))
          : WidgetStateProperty.all(Size(88, sizingProps.height)),
      maximumSize: isFullWidth
          ? WidgetStateProperty.all(Size.fromHeight(sizingProps.height))
          : null,
      elevation: WidgetStateProperty.all(0),
      shadowColor: WidgetStateProperty.all(Colors.transparent),
      shape: WidgetStateProperty.all(
        const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppColors.radiusMd)),
        ),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.hovered)) {
          return colorProps.foregroundColor.withValues(alpha: 0.08);
        }
        if (states.contains(WidgetState.pressed)) {
          return colorProps.foregroundColor.withValues(alpha: 0.12);
        }
        return null;
      }),
    );

    switch (variant) {
      case AppButtonVariant.outlined:
        return OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: baseStyle,
          child: buttonContent,
        );
      case AppButtonVariant.text:
        return TextButton(
          onPressed: isLoading ? null : onPressed,
          style: baseStyle,
          child: buttonContent,
        );
      case AppButtonVariant.filled:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: baseStyle,
          child: buttonContent,
        );
    }
  }
}
