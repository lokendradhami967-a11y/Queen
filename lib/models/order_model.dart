import 'order_item_model.dart';

// Why: Represents a completed customer order tracked across customer and admin screens.
class OrderModel {
  final String id;
  final String userId;
  final List<OrderItemModel> items;
  final double totalAmount;
  final String status;
  final String paymentId;
  final String addressId;
  final DateTime orderDate;

  const OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.paymentId,
    required this.addressId,
    required this.orderDate,
  });

  // Why: copyWith lets admins update order status and customers cancel pending orders cleanly.
  OrderModel copyWith({
    String? id,
    String? userId,
    List<OrderItemModel>? items,
    double? totalAmount,
    String? status,
    String? paymentId,
    String? addressId,
    DateTime? orderDate,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentId: paymentId ?? this.paymentId,
      addressId: addressId ?? this.addressId,
      orderDate: orderDate ?? this.orderDate,
    );
  }

  // Why: JSON helpers prepare the model for REST API serialization.
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: json['status'] as String,
      paymentId: json['paymentId'] as String,
      addressId: json['addressId'] as String,
      orderDate: DateTime.parse(json['orderDate'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'items': items.map((e) => e.toJson()).toList(),
        'totalAmount': totalAmount,
        'status': status,
        'paymentId': paymentId,
        'addressId': addressId,
        'orderDate': orderDate.toIso8601String(),
      };
}
