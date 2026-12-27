// Why: Represents a product in the catalog shared by customer and admin flows.
class ProductModel {
  final String productId;
  final String categoryId;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String imageUrl;

  const ProductModel({
    required this.productId,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.imageUrl,
  });

  // Why: copyWith makes admin edits and stock updates safe and immutable.
  ProductModel copyWith({
    String? productId,
    String? categoryId,
    String? name,
    String? description,
    double? price,
    int? stock,
    String? imageUrl,
  }) {
    return ProductModel(
      productId: productId ?? this.productId,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  // Why: JSON helpers prepare the model for REST API requests and responses.
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      productId: json['productId'] as String,
      categoryId: json['categoryId'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] as int? ?? 0,
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'categoryId': categoryId,
        'name': name,
        'description': description,
        'price': price,
        'stock': stock,
        'imageUrl': imageUrl,
      };
}
