import 'package:flutter/material.dart';
import 'package:sigma_track/core/extensions/theme_extension.dart';
import 'package:sigma_track/core/themes/app_colors.dart';
import 'package:sigma_track/feature/asset/domain/entities/asset.dart';
import 'package:sigma_track/shared/presentation/widgets/app_image.dart';
import 'package:sigma_track/shared/presentation/widgets/label_ui.dart';

/// Asset list row: thumbnail, monospace tag, name, brand/model, status chips.
class AssetTile extends StatelessWidget {
  final Asset asset;
  final bool isDisabled;
  final bool isSelected;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onSelect;
  final VoidCallback? onLongPress;

  const AssetTile({
    super.key,
    required this.asset,
    this.isDisabled = false,
    this.isSelected = false,
    this.onTap,
    this.onSelect,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    String? displayImageUrl;
    if (asset.images != null && asset.images!.isNotEmpty) {
      final primaryImg = asset.images!
          .where((img) => img.isPrimary)
          .firstOrNull;
      displayImageUrl = primaryImg?.imageUrl ?? asset.images!.first.imageUrl;
    }

    final brandModel = [
      asset.brand,
      asset.model,
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');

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
                if (displayImageUrl != null)
                  AppImage(
                    imageUrl: displayImageUrl,
                    size: ImageSize.large,
                    shape: ImageShape.rectangle,
                    fit: BoxFit.cover,
                    showBorder: true,
                    borderColor: c.border,
                    borderWidth: 1,
                    placeholder: ColoredBox(
                      color: c.surfaceVariant,
                      child: Icon(
                        Icons.image_outlined,
                        size: 20,
                        color: c.textTertiary,
                      ),
                    ),
                  )
                else
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: c.surfaceVariant,
                      borderRadius: BorderRadius.circular(AppColors.radiusMd),
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      color: c.textTertiary,
                    ),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CodeText(asset.assetTag, fontSize: 13),
                      const SizedBox(height: 2),
                      Text(
                        asset.assetName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleMedium,
                      ),
                      if (brandModel.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          brandModel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    LabelChip(
                      label: asset.status.label,
                      tone: LabelChip.forStatus(asset.status),
                    ),
                    const SizedBox(height: 6),
                    LabelChip(
                      label: asset.condition.label,
                      tone: LabelChip.forCondition(asset.condition),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
