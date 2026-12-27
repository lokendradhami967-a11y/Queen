// Why: Represents a single product line inside the user's shopping cart.
class CartItemModel {
  final String itemId;
  final String cartId;
  final String productId;
  final String productName;
  final String imageUrl;
  final double price;
  final int quantity;

  const CartItemModel({
    required this.itemId,
    required this.cartId,
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    required this.quantity,
  });

  // Why: Computed getter fixes the missing 'subtotal' error in CartModel and
  // CartItemTile, keeping line-item pricing logic in one place.
  double get subtotal => price * quantity;

  // Why: copyWith enables immutable quantity updates inside CartController.
  CartItemModel copyWith({
    String? itemId,
    String? cartId,
    String? productId,
    String? productName,
    String? imageUrl,
    double? price,
    int? quantity,
  }) {
    return CartItemModel(
      itemId: itemId ?? this.itemId,
      cartId: cartId ?? this.cartId,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  // Why: JSON serialization prepares this model for REST API integration.
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      itemId: json['itemId'] as String,
      cartId: json['cartId'] as String,
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      imageUrl: json['imageUrl'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'cartId': cartId,
        'productId': productId,
        'productName': productName,
        'imageUrl': imageUrl,
        'price': price,
        'quantity': quantity,
      };
}
