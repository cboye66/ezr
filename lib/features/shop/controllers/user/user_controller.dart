import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/user/user_repository.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:get/get.dart';

class CustomerController extends EasyRBaseController<UserModel> {
  static CustomerController get instance => Get.find();

  final _userRepository = Get.put(UserRepository());

  sortByName(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (UserModel user) => user.fullName.toLowerCase());
  }

  @override
  bool containsSearchQuery(UserModel user, String query) {
    return user.username.toLowerCase().contains(query.toLowerCase()) || user.fullName.toLowerCase().contains(query.toLowerCase()) ;
  }
  
  @override
  Future<void> deleteItem(UserModel user) async {
    await _userRepository.deleteUser(user.id);
  }
  
  @override
  Future<List<UserModel>> fetchItems() async {
    final fetchedUsers = await _userRepository.getAllUsers();

    return fetchedUsers;
  }

  UserModel fetchItem(String id) {
    return allItems.firstWhere((elt) => elt.id == id);
  }

}