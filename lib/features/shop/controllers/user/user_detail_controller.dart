import 'package:easyriz/data/repositories/user/address_repository.dart';
import 'package:easyriz/data/repositories/user/user_repository.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';


class CustomerDetailController extends GetxController {

  static CustomerDetailController get instance => Get.find();

  RxBool ordersLoading = true.obs;
  RxBool addressesLoading = true.obs;
  RxInt sortColumnIndex = 1.obs;
  RxBool sortAscending = true.obs;
  //RxBool isLoading = true.obs;
  RxList<bool> selectedRows = <bool>[].obs;
  Rx<UserModel> customer = UserModel.empty().obs;
  final addressRepository = Get.put(AddressRepository());
  final searchTextController = Get.put(TextEditingController());
  
  
  RxList<OrderModel> allCustomerOrders = <OrderModel>[].obs;
  RxList<OrderModel> filteredCustomerOrders = <OrderModel>[].obs;


  Future<void> getCustomerOrders() async {
    try {
      ordersLoading.value = true;

      if(customer.value.id != null && customer.value.id!.isNotEmpty) {
        customer.value.orders = await UserRepository.instance.fetchUserOrders(customer.value.id!);
      }

      allCustomerOrders.assignAll(customer.value.orders ?? []);

      filteredCustomerOrders.assignAll(customer.value.orders ?? []);

      selectedRows.assignAll(List.generate(customer.value.orders != null ? customer.value.orders!.length : 0, (index) => false));

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: 'Ooops', message: 'Fetching customer orders failed');
    } finally {
      ordersLoading.value = false;
    }
  }

  Future<void> getCustomerAddresses() async {
    try {
      addressesLoading.value = true;

      if(customer.value.id != null && customer.value.id!.isNotEmpty) {
        customer.value.addresses = await addressRepository.fetchCustomerAddresses(customer.value.id!);
      }

    } catch(e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: 'Oooops', message: e.toString());
    } finally {
      addressesLoading.value = false;
    }
  }

  void searchQuery(String query) {
    filteredCustomerOrders.assignAll(
      allCustomerOrders.where((customer) => 
        customer.id!.toLowerCase().contains(query.toLowerCase()) || customer.orderDate.toString().contains(query.toLowerCase())
      )
    );
  }

  void sortById(int sortColumnIndex, bool ascending) {
    sortAscending.value = ascending;
    filteredCustomerOrders.sort((a, b) {
      if(ascending) {
        return a.userId.toLowerCase().compareTo(b.userId.toLowerCase());
      } else {
        return b.userId.toLowerCase().compareTo(a.userId.toLowerCase());
      }
    });
    this.sortColumnIndex.value = sortColumnIndex;
  }
  
}