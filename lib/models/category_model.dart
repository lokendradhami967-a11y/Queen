// Why: Represents a product category for filtering on Home, Categories, and Admin screens.
class CategoryModel {
  final String categoryId;
  final String name;
  final String description;
  final String imageUrl;

  const CategoryModel({
    required this.categoryId,
    required this.name,
    required this.description,
    required this.imageUrl,
  });

  // Why: copyWith simplifies immutable updates when admins edit category details.
  CategoryModel copyWith({
    String? categoryId,
    String? name,
    String? description,
    String? imageUrl,
  }) {
    return CategoryModel(
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  // Why: JSON helpers support future Node.js backend integration.
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      categoryId: json['categoryId'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'categoryId': categoryId,
        'name': name,
        'description': description,
        'imageUrl': imageUrl,
      };
}
