import 'dart:math';

import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../constants/enums.dart';

class EasyRHelperFunctions {

  static DateTime getStartOfWeek(DateTime date) {
    final int daysUntilMonday = date.weekday - 1;
    final DateTime startOfWeek = date.subtract(Duration(days: daysUntilMonday));
    return DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day, 0, 0, 0, 0, 0);
  }

  static Color getOrderStatusColor(OrderStatus value) {
    if (OrderStatus.pending == value) {
      return Colors.blue;
    } else if (OrderStatus.processing == value) {
      return Colors.orange;
    } else if (OrderStatus.shipped == value) {
      return Colors.purple;
    } else if (OrderStatus.delivered == value) {
      return Colors.green;
    } else if (OrderStatus.cancelled == value) {
      return Colors.red;
    } else {
      return Colors.grey;
    }
  }

  static Color? getColor(String value) {
    /// Define your product specific colors here and it will match the attribute colors and show specific 🟠🟡🟢🔵🟣🟤

    if (value == 'Green') {
      return Colors.green;
    } else if (value == 'Green') {
      return Colors.green;
    } else if (value == 'Red') {
      return Colors.red;
    } else if (value == 'Blue') {
      return Colors.blue;
    } else if (value == 'Pink') {
      return Colors.pink;
    } else if (value == 'Grey') {
      return Colors.grey;
    } else if (value == 'Purple') {
      return Colors.purple;
    } else if (value == 'Black') {
      return Colors.black;
    } else if (value == 'White') {
      return Colors.white;
    } else if (value == 'Yellow') {
      return Colors.yellow;
    } else if (value == 'Orange') {
      return Colors.deepOrange;
    } else if (value == 'Brown') {
      return Colors.brown;
    } else if (value == 'Teal') {
      return Colors.teal;
    } else if (value == 'Indigo') {
      return Colors.indigo;
    } else {
      return null;
    }
  }

  static void showSnackBar(String message) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  static void showAlert(String title, String message) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    } else {
      return '${text.substring(0, maxLength)}...';
    }
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Size screenSize() {
    return MediaQuery.of(Get.context!).size;
  }

  static double screenHeight() {
    return MediaQuery.of(Get.context!).size.height;
  }

  static double screenWidth() {
    return MediaQuery.of(Get.context!).size.width;
  }

  static String getFormattedDate(DateTime date, {String format = 'dd MMM yyyy'}) {
    return DateFormat(format).format(date);
  }

  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  static List<Widget> wrapWidgets(List<Widget> widgets, int rowSize) {
    final wrappedList = <Widget>[];
    for (var i = 0; i < widgets.length; i += rowSize) {
      final rowChildren = widgets.sublist(i, i + rowSize > widgets.length ? widgets.length : i + rowSize);
      wrappedList.add(Row(children: rowChildren));
    }
    return wrappedList;
  }

  static List<OrderModel> generateOrders (int count){
    final orders = <OrderModel>[];
    var rng = Random();
    final int day = DateTime.now().day;
    for (var i=0; i < count; i += 1) {
      final day1 = day - rng.nextInt(7);
      final day2 = day1 + ((day > day1) ? rng.nextInt(day - day1) : 5);
      
      final order = OrderModel(
        docId: "ER26-0${rng.nextInt(100000)}",
        status: OrderStatus.values[rng.nextInt(4)],
        totalAmount: rng.nextDouble() * 100 ,
        orderDate: DateTime(2025, 12, day1, rng.nextInt(23), rng.nextInt(59), rng.nextInt(59)),
        deliveryDate: DateTime(2025, 12, day2, rng.nextInt(23), rng.nextInt(59), rng.nextInt(59)), 
        userId: 'user${rng.nextInt(99)}', 
        taxCost: 0,
        shippingCost: 0,
        deliveryAddress: generateAddress(),
        billingAddressSameAsShipping: true ,
        items: generateItems(rng.nextInt(5) + 1)

      );
      
      orders.add(order);
    }
    return orders;
  }
  
  static List<CartItemModel> generateItems(int count) {
    final items = <CartItemModel>[];
    var rng = Random();
    final brandNames = ['Nike','Adidas','Intel','Starlink', 'Gucci'];

    for(var i=0; i< count; i+=1) {
      final item = CartItemModel(
        productId: "PdI26-0${rng.nextInt(100000)}", 
        title: 'The product title ${rng.nextInt(3) + 52}', 
        quantity: rng.nextInt(10) + 1,
        price: (rng.nextDouble() + 0.1) * 100,
        brandName: brandNames[rng.nextInt(brandNames.length)],
        variationId: 'ER-V221',
        selectedVariation: {'Size': 'EU32', 'Color': 'Blue'}
      );
      items.add(item);
    }
    return items;    
  }

  static AddressModel generateAddress() {
    return generateAddresses(1).first;
  }

  static List<AddressModel> generateAddresses(int count) {
    final items = <AddressModel>[];
    var rng = Random();
    final city = ['Bamenda','Buea','Yaounde','Limbe', 'Douala'];

    for(var i=0; i< count; i+=1) {
      final item = AddressModel(
        city: city[rng.nextInt(city.length)],
        name: 'PRN Order',
        userId: rng.nextInt(100).toString(),
        phoneNumber: '+237 ${rng.nextInt(10000005) + 7234567891}', 
        street: 'Ste Idmwn', 
        state: '', 
        postalCode: '${rng.nextInt(10000) +20000}', 
        country: 'Cameroon',
        selectedAddress: i == 0 ? true : false,
      );
      items.add(item);
    }
    return items;    
  }  

  static String capitalize(String s) {
    if (s.isEmpty) return s;
    return "${s[0].toUpperCase()}${s.substring(1)}";
  }

  static Future<List<UserModel>> generateUsers(int count) async {

    final users = <UserModel>[];
    var rng = Random();
    
    for (var i=0; i<count; i+=1) {
      final user = UserModel(
        id: i.toString(),
        firstName: 'Fame $i',
        lastName: 'Lame Jr. $i',
        email: 'a$i.em@ke.com', 
        username: 'user$i-name', 
        phoneNumber: '+237 $i 12345 $i',
        role: AppRole.user,
        createdAt: DateTime.now(),
        orders: generateOrders(rng.nextInt(10) + 1),
        addresses: generateAddresses(rng.nextInt(3) + 1)
      );
      users.add(user);
    }
    return users;
  }
}
