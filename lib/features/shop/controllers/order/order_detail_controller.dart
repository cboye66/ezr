import 'package:easyriz/data/repositories/user/user_repository.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';

class OrderDetailController extends GetxController {

  static OrderDetailController get instance => Get.find();

  RxBool isLoading = true.obs;
  Rx<OrderModel> order = OrderModel.empty().obs;
  Rx<UserModel> customer = UserModel.empty().obs;


  Future<void> getCustomerOfCurrentOrder() async {
    try {
      isLoading.value = true;

      final user = await UserRepository.instance.fetchUserDetails(order.value.userId);

      customer.value = user;

    } catch (e) {
      EasyRLoaders.errorSnackBar(title: 'Ooops', message: 'Fetching customer details failed');
    } finally {
      isLoading.value = false;
    }
  }

  
}