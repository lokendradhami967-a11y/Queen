// Why: Snapshots each product's name, image, and price at the time of ordering
// so later catalog edits never change historical orders.
class OrderItemModel {
  final String orderItemId;
  final String orderId;
  final String productId;
  final String productName;
  final String imageUrl;
  final int quantity;
  final double price;

  const OrderItemModel({
    required this.orderItemId,
    required this.orderId,
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.quantity,
    required this.price,
  });

  // Why: Computes line-item subtotal dynamically to keep order totals consistent.
  double get subtotal => price * quantity;

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      orderItemId: json['orderItemId'] as String,
      orderId: json['orderId'] as String,
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      imageUrl: json['imageUrl'] as String? ?? '',
      quantity: json['quantity'] as int,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'orderItemId': orderItemId,
        'orderId': orderId,
        'productId': productId,
        'productName': productName,
        'imageUrl': imageUrl,
        'quantity': quantity,
        'price': price,
      };
}
