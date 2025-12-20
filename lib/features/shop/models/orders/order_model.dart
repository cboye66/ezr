import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';

class OrderModel {
  final String id;
  final String userId;
  final double totalAmount;
  final DateTime orderDate;
  final DateTime? deliveryDate;
  OrderStatus status;

  OrderModel({
    required this.id,
    this.userId = '',
    required this.totalAmount,
    required this.orderDate,
    required this.status, 
    this.deliveryDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'totalAmount': totalAmount,
      'orderDate': orderDate,
      'deliveryDate': deliveryDate,
      'status': status,
    };
  }

  String get formattedOrderDate => EasyRHelperFunctions.getFormattedDate(orderDate);

  String get formattedDeliveryDate => deliveryDate != null ? EasyRHelperFunctions.getFormattedDate(deliveryDate!) : '';



}
