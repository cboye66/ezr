import 'package:easyriz/common/widgets/containers/circular_container.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

/// A customized choice chip that can act like a radio button.
class EasyRChoiceChip extends StatelessWidget {
  /// Create a chip that acts like a radio button.
  ///
  /// Parameters:
  ///   - text: The label text for the chip.
  ///   - selected: Whether the chip is currently selected.
  ///   - onSelected: Callback function when the chip is selected.
  const EasyRChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    return Theme(
      // Use a transparent canvas color to match the existing styling.
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        // Use this function to get Colors as a Chip
        avatar: EasyRHelperFunctions.getColor(text) != null
            ? EasyRCircularContainer(width: 50, height: 50, backgroundColor: EasyRHelperFunctions.getColor(text)!)
            : null,
        selected: selected,
        onSelected: onSelected,
        backgroundColor: EasyRHelperFunctions.getColor(text),
        labelStyle: TextStyle(color: selected ? EasyRColors.white : null),
        shape: EasyRHelperFunctions.getColor(text) != null ? const CircleBorder() : null,
        label: EasyRHelperFunctions.getColor(text) == null ? Text(text) : const SizedBox(),
        padding: EasyRHelperFunctions.getColor(text) != null ? const EdgeInsets.all(0) : null,
        labelPadding: EasyRHelperFunctions.getColor(text) != null ? const EdgeInsets.all(0) : null,
      ),
    );
  }
}
