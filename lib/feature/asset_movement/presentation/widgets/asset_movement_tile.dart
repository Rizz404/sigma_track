import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sigma_track/core/extensions/localization_extension.dart';
import 'package:sigma_track/core/extensions/theme_extension.dart';
import 'package:sigma_track/core/themes/app_colors.dart';
import 'package:sigma_track/feature/asset_movement/domain/entities/asset_movement.dart';
import 'package:sigma_track/shared/presentation/widgets/label_ui.dart';

/// A movement rendered as a waybill routing strip (FROM -> TO), as on the web.
class AssetMovementTile extends ConsumerWidget {
  final AssetMovement assetMovement;
  final bool isDisabled;
  final bool isSelected;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onSelect;
  final VoidCallback? onLongPress;

  const AssetMovementTile({
    super.key,
    required this.assetMovement,
    this.isDisabled = false,
    this.isSelected = false,
    this.onTap,
    this.onSelect,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final m = assetMovement;
    const radius = BorderRadius.all(Radius.circular(AppColors.radiusLg));

    return Card(
      color: isSelected ? c.primaryContainer : c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: isSelected ? c.textPrimary : c.border,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: isDisabled
            ? null
            : (onSelect != null ? () => onSelect!(!isSelected) : onTap),
        onLongPress: isDisabled ? null : onLongPress,
        borderRadius: radius,
        child: Opacity(
          opacity: isDisabled ? 0.5 : 1.0,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                if (onSelect != null) ...[
                  SizedBox.square(
                    dimension: 24,
                    child: Checkbox(
                      value: isSelected,
                      onChanged: isDisabled ? null : onSelect,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: WaybillStrip(
                    tag:
                        m.asset?.assetTag ??
                        context.l10n.assetMovementUnknownTag,
                    name:
                        m.asset?.assetName ??
                        context.l10n.assetMovementUnknownAsset,
                    from: WaybillStop(
                      location: m.fromLocation?.locationName,
                      person: m.fromUser?.fullName,
                    ),
                    to: WaybillStop(
                      location: m.toLocation?.locationName,
                      person: m.toUser?.fullName,
                    ),
                    fromLabel: context.l10n.assetMovementFromLocationLabel,
                    toLabel: context.l10n.assetMovementToLocationLabel,
                    notSetLabel: context.l10n.assetMovementUnknown,
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(DateFormat('dd MMM yyyy').format(m.movementDate)),
                        Text(
                          DateFormat('HH:mm').format(m.movementDate),
                          style: context.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
