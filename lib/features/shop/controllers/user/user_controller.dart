import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/user/user_repository.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerController extends EasyRBaseController<UserModel> {
  static CustomerController get instance => Get.find();

  final _userRepository = Get.put(UserRepository());

  sortByName(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (UserModel user) => user.username.toLowerCase());
  }

  @override
  bool containsSearchQuery(UserModel user, String query) {
    return user.username.toLowerCase().contains(query.toLowerCase()) ||
        user.email.toLowerCase().contains(query.toLowerCase());
  }

  @override
  Future<void> deleteItem(UserModel user) async {
    await _userRepository.deleteUser(user.id);
  }

  @override
  Future<List<UserModel>> fetchItems() async {
    return _userRepository.getAllUsers();
  }

  UserModel fetchItem(String id) {
    return allItems.firstWhere((elt) => elt.id == id);
  }

  Future<void> updateUserRole(UserModel user, UserRole newRole) async {
    if (user.id == null || user.id!.isEmpty) return;
    try {
      await _userRepository.updateUserRole(user.id!, newRole);
      final idx = allItems.indexWhere((u) => u.id == user.id);
      if (idx != -1) {
        allItems[idx].userRole = newRole;
        allItems.refresh();
        filteredItems.refresh();
      }
      EasyRLoaders.successSnackBar(title: 'Role updated', message: '${user.username} is now ${newRole.name}');
    } catch (e) {
      EasyRLoaders.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  void showRoleEditor(BuildContext context, UserModel user) {
    final selectedRole = Rx<UserRole>(user.userRole);
    Get.defaultDialog(
      title: 'Edit Role — ${user.username}',
      content: Obx(() => Column(
        mainAxisSize: MainAxisSize.min,
        children: UserRole.values.map((role) => RadioListTile<UserRole>(
          title: Text(role.name),
          value: role,
          // ignore: deprecated_member_use
          groupValue: selectedRole.value,
          // ignore: deprecated_member_use
          onChanged: (v) => selectedRole.value = v!,
        )).toList(),
      )),
      confirm: ElevatedButton(
        onPressed: () {
          Get.back();
          updateUserRole(user, selectedRole.value);
        },
        child: const Text('Save'),
      ),
      cancel: TextButton(
        onPressed: Get.back,
        child: const Text('Cancel'),
      ),
    );
  }
}