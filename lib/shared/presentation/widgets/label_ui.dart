import 'package:flutter/material.dart';
import 'package:sigma_track/core/enums/model_entity_enums.dart';
import 'package:sigma_track/core/extensions/theme_extension.dart';
import 'package:sigma_track/core/themes/app_colors.dart';
import 'package:sigma_track/core/themes/app_theme.dart';

/// Shared pieces of the "Waybill & Asset Label" world, ported from inventory-web
/// (`LabelMark`, `Chip`, `ThermalLabel`, `Waybill`).

/// Brand mark: a tiny asset label (Data Matrix block + priority sticker).
/// Same 32-unit geometry as the web favicon and the launcher icon.
class LabelMark extends StatelessWidget {
  const LabelMark({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(size: Size.square(size), painter: _LabelMarkPainter()),
    );
  }
}

class _LabelMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 32);
    void rect(double x, double y, double w, double h, Color c) =>
        canvas.drawRect(Rect.fromLTWH(x, y, w, h), Paint()..color = c);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3, 6, 26, 20),
        const Radius.circular(2),
      ),
      Paint()..color = AppColors.paper,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3, 6, 26, 20),
        const Radius.circular(2),
      ),
      Paint()
        ..color = AppColors.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    rect(7, 10, 9, 9, AppColors.ink);
    rect(9, 12, 2, 2, AppColors.paper);
    rect(12, 15, 2, 2, AppColors.paper);
    rect(19, 10, 6, 3, AppColors.sticker);
    rect(19, 16, 6, 2, AppColors.ink);
    rect(7, 21, 18, 1.5, AppColors.ink);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Wordmark: label mark + product name, as in the web rail header.
class LabelWordmark extends StatelessWidget {
  const LabelWordmark({super.key, required this.name, this.markSize = 24});

  final String name;
  final double markSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        LabelMark(size: markSize),
        const SizedBox(width: 8),
        Text(
          name,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

/// Monospace text for codes (asset tag, serial, location/category code) only.
class CodeText extends StatelessWidget {
  const CodeText(
    this.code, {
    super.key,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w700,
    this.color,
    this.maxLines = 1,
  });

  final String code;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      code,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: AppTheme.code(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color ?? context.colors.textPrimary,
      ),
    );
  }
}

enum LabelTone { ok, neutral, attention, sticker, gone, bad, outline }

/// Status chip. Ledger green = OK, sticker orange = attention, solid ink = gone.
class LabelChip extends StatelessWidget {
  const LabelChip({super.key, required this.label, required this.tone});

  final String label;
  final LabelTone tone;

  @override
  Widget build(BuildContext context) {
    final s = context.semantic;
    final c = context.colors;
    final dark = context.isDarkMode;
    final (Color bg, Color fg) = switch (tone) {
      LabelTone.ok => (s.successLight, s.success),
      LabelTone.neutral => (
        c.primaryContainer,
        dark ? c.textPrimary : AppColors.kraftInk,
      ),
      LabelTone.attention => (s.warningLight, s.warning),
      LabelTone.sticker => (AppColors.sticker, AppColors.ink),
      LabelTone.gone => (c.textPrimary, c.background),
      LabelTone.bad => (s.errorLight, s.error),
      LabelTone.outline => (Colors.transparent, c.textSecondary),
    };
    return Container(
      constraints: const BoxConstraints(minHeight: 24),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppColors.radiusSm),
        border: tone == LabelTone.outline
            ? Border.all(color: c.borderHover)
            : null,
      ),
      child: Text(
        label,
        maxLines: 1,
        style: context.textTheme.labelMedium?.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static LabelTone forStatus(AssetStatus v) => switch (v) {
    AssetStatus.active => LabelTone.ok,
    AssetStatus.maintenance => LabelTone.attention,
    AssetStatus.disposed || AssetStatus.lost => LabelTone.gone,
  };

  static LabelTone forCondition(AssetCondition v) => switch (v) {
    AssetCondition.good => LabelTone.ok,
    AssetCondition.fair => LabelTone.neutral,
    AssetCondition.poor => LabelTone.attention,
    AssetCondition.damaged => LabelTone.bad,
  };

  static LabelTone forPriority(IssuePriority v) => switch (v) {
    IssuePriority.low || IssuePriority.medium => LabelTone.neutral,
    IssuePriority.high => LabelTone.attention,
    IssuePriority.critical => LabelTone.sticker,
  };

  static LabelTone forIssueStatus(IssueStatus v) => switch (v) {
    IssueStatus.open => LabelTone.attention,
    IssueStatus.inProgress => LabelTone.neutral,
    IssueStatus.resolved => LabelTone.ok,
    IssueStatus.closed => LabelTone.outline,
  };
}

/// Plain panel: label white, hairline rule, 8px corners, no shadow.
class LabelPanel extends StatelessWidget {
  const LabelPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
        border: Border.all(color: context.colors.border),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Printed asset label: Data Matrix slot, monospace tag, name, meta, and a
/// perforated tear edge. Signature surface of asset detail and scan result.
class ThermalLabel extends StatelessWidget {
  const ThermalLabel({
    super.key,
    required this.tag,
    required this.name,
    required this.matrix,
    this.meta,
    this.sticker,
  });

  final String tag;
  final String name;

  /// Data Matrix image (or a placeholder) for the square slot.
  final Widget matrix;
  final Widget? meta;
  final Widget? sticker;

  @override
  Widget build(BuildContext context) {
    // A thermal label stays paper-white in dark mode too; it is a physical object.
    const ink = AppColors.ink;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.label,
        borderRadius: BorderRadius.circular(AppColors.radiusMd),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F151515),
            offset: Offset(0, 1),
            blurRadius: 2,
          ),
          BoxShadow(
            color: Color(0x24151515),
            offset: Offset(0, 6),
            blurRadius: 16,
            spreadRadius: -6,
          ),
        ],
      ),
      child: CustomPaint(
        foregroundPainter: _PerforationPainter(context.colors.background),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox.square(dimension: 88, child: matrix),
              const SizedBox(width: 16),
              Expanded(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 88),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              tag,
                              style: AppTheme.code(fontSize: 18, color: ink),
                            ),
                          ),
                          if (sticker != null) ...[
                            const SizedBox(width: 8),
                            sticker!,
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        name,
                        style: context.textTheme.titleMedium?.copyWith(
                          color: ink,
                          height: 1.3,
                        ),
                      ),
                      if (meta != null) ...[
                        const SizedBox(height: 8),
                        DefaultTextStyle.merge(
                          style: context.textTheme.bodySmall?.copyWith(
                            color: AppColors.ink2,
                          ),
                          child: IconTheme.merge(
                            data: const IconThemeData(
                              color: AppColors.ink3,
                              size: 15,
                            ),
                            child: meta!,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Holes punched along the bottom edge, filled with the surface behind the label.
class _PerforationPainter extends CustomPainter {
  _PerforationPainter(this.hole);

  final Color hole;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = hole;
    for (double x = 14; x < size.width - 10; x += 8) {
      canvas.drawCircle(Offset(x, size.height), 1.6, paint);
    }
  }

  @override
  bool shouldRepaint(_PerforationPainter old) => old.hole != hole;
}

/// One stop on a waybill: a location and/or a person.
class WaybillStop {
  const WaybillStop({this.location, this.person});

  final String? location;
  final String? person;

  bool get isEmpty =>
      (location == null || location!.isEmpty) &&
      (person == null || person!.isEmpty);
}

/// A movement as a waybill routing strip: tag + name, then FROM -> TO stops.
class WaybillStrip extends StatelessWidget {
  const WaybillStrip({
    super.key,
    this.tag,
    this.name,
    required this.from,
    required this.to,
    required this.fromLabel,
    required this.toLabel,
    required this.notSetLabel,
    this.trailing,
  });

  final String? tag;
  final String? name;
  final WaybillStop from;
  final WaybillStop to;
  final String fromLabel;
  final String toLabel;
  final String notSetLabel;

  /// Date / actor column.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (tag != null)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    CodeText(tag!),
                    if (name != null) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          name!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ],
                ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _StopBox(
                    semanticLabel: fromLabel,
                    stop: from,
                    notSet: notSetLabel,
                  ),
                  Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: context.isDarkMode
                        ? AppColors.sticker
                        : AppColors.stickerInk,
                  ),
                  _StopBox(
                    semanticLabel: toLabel,
                    stop: to,
                    notSet: notSetLabel,
                  ),
                ],
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 12),
          DefaultTextStyle.merge(
            textAlign: TextAlign.right,
            style: context.textTheme.bodySmall?.copyWith(
              color: c.textSecondary,
            ),
            child: trailing!,
          ),
        ],
      ],
    );
  }
}

class _StopBox extends StatelessWidget {
  const _StopBox({
    required this.semanticLabel,
    required this.stop,
    required this.notSet,
  });

  final String semanticLabel;
  final WaybillStop stop;
  final String notSet;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = context.textTheme.bodySmall?.copyWith(color: c.textPrimary);
    Widget part(IconData icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: c.textTertiary),
        const SizedBox(width: 3),
        Flexible(
          child: Text(text, style: style, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
    return Semantics(
      label: semanticLabel,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(AppColors.radiusSm),
        ),
        child: stop.isEmpty
            ? Text(notSet, style: style?.copyWith(color: c.textTertiary))
            : Wrap(
                spacing: 8,
                children: [
                  if (stop.location?.isNotEmpty ?? false)
                    part(Icons.place_outlined, stop.location!),
                  if (stop.person?.isNotEmpty ?? false)
                    part(Icons.person_outline, stop.person!),
                ],
              ),
      ),
    );
  }
}
