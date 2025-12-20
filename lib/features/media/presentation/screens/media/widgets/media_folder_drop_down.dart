import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/get_utils.dart';

class MediaFolderDropDown extends StatelessWidget {
  const MediaFolderDropDown({super.key, required this.onChanged});

  final void Function(MediaCategory?)? onChanged;

  @override
  Widget build(BuildContext context) {
    final controller = MediaController.instance;
    return Obx(
      () => SizedBox(
        width: 150,
        child: DropdownButtonFormField(
          isExpanded: false,
          initialValue: controller.selectedPath.value,
          items: MediaCategory.values.map((e) => DropdownMenuItem(value: e, child: Text(e.name.capitalize.toString()))).toList(),
          onChanged: onChanged
        ),
      ),
    );
  }
}