import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

/// Widget for displaying action buttons for table rows
class EasyRTableActionButtons extends StatelessWidget {
  const EasyRTableActionButtons({
    super.key,
    this.view = false,
    this.edit = true,
    this.delete = true,
    this.onViewPressed,
    this.onEditPressed,
    this.onDeletePressed,
  });

  final bool view;
  final bool edit;
  final bool delete;
  final VoidCallback? onViewPressed;
  final VoidCallback? onEditPressed;
  final VoidCallback? onDeletePressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (view) _ActionIcon(icon: Iconsax.eye, color: EasyRColors.darkerGrey, onTap: onViewPressed),
        if (edit) _ActionIcon(icon: Iconsax.edit, color: EasyRColors.primary, onTap: onEditPressed),
        if (delete) _ActionIcon(icon: Iconsax.trash, color: EasyRColors.error, onTap: onDeletePressed),
      ],
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({required this.icon, required this.color, this.onTap});
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
}

