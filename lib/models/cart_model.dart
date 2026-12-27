import 'cart_item_model.dart';

// Why: Holds a user's active cart items and computes cart-wide totals.
// Unused import of order_item_model.dart was removed to eliminate analyzer warning.
class CartModel {
  final String cartId;
  final String userId;
  final List<CartItemModel> items;

  const CartModel({
    required this.cartId,
    required this.userId,
    required this.items,
  });

  // Why: Aggregates every item's subtotal so cart and checkout always agree.
  double get totalAmount {
    double total = 0;
    for (final item in items) {
      total += item.subtotal;
    }
    return total;
  }

  // Why: Counts total units across all items for the app bar cart badge.
  int get totalItems {
    int count = 0;
    for (final item in items) {
      count += item.quantity;
    }
    return count;
  }

  // Why: JSON serialization prepares this model for REST API integration.
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      cartId: json['cartId'] as String,
      userId: json['userId'] as String,
      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'cartId': cartId,
        'userId': userId,
        'items': items.map((e) => e.toJson()).toList(),
      };
}
