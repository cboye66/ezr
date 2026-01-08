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

  /// Flag to determine whether the view button is enabled
  final bool view;

  /// Flag to determine whether the edit button is enabled
  final bool edit;

  /// Flag to determine whether the delete button is enabled
  final bool delete;

  /// Callback function for when the view button is pressed
  final VoidCallback? onViewPressed;

  /// Callback function for when the edit button is pressed
  final VoidCallback? onEditPressed;

  /// Callback function for when the delete button is pressed
  final VoidCallback? onDeletePressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (view)
          IconButton(
            iconSize: 18,
            onPressed: onViewPressed,
            icon: const Icon(Iconsax.eye, color: EasyRColors.darkerGrey),
          ),
        if (edit)
          IconButton(
            iconSize: 18,
            onPressed: onEditPressed,
            icon: const Icon(Iconsax.edit, color: EasyRColors.primary),
          ),
        if (delete)
          IconButton(
            iconSize: 18,
            onPressed: onDeletePressed,
            icon: const Icon(Iconsax.trash, color: EasyRColors.error),
          ),
      ],
    );
  }
}
