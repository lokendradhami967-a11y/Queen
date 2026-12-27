import 'package:my_flutter_app/models/category_model.dart';
import 'package:my_flutter_app/models/product_model.dart';
import 'package:my_flutter_app/services/api_client.dart';

// Why: Handles all product and category REST API calls for both customer
// browsing/search and admin catalog management (CRUD).
class ProductService {
  final ApiClient _apiClient;

  ProductService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  // Why: Fetches the full product catalog for the Home storefront and Admin list.
  Future<List<ProductModel>> fetchAllProducts() async {
    final data = await _apiClient.get('/products') as List<dynamic>;
    return data
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Why: Fetches detailed information for a single product using its ID.
  Future<ProductModel> fetchProductById(String productId) async {
    final data =
        await _apiClient.get('/products/$productId') as Map<String, dynamic>;
    return ProductModel.fromJson(data);
  }

  // Why: Filters products server-side by category ID for fast browsing.
  Future<List<ProductModel>> fetchProductsByCategory(String categoryId) async {
    final data = await _apiClient.get(
      '/products',
      queryParams: {'categoryId': categoryId},
    ) as List<dynamic>;
    return data
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Why: Sends search text and optional category filter to the backend search endpoint.
  Future<List<ProductModel>> searchProducts({
    required String query,
    String? categoryId,
  }) async {
    final params = <String, String>{'q': query};
    if (categoryId != null && categoryId.isNotEmpty) {
      params['categoryId'] = categoryId;
    }

    final data = await _apiClient.get(
      '/products/search',
      queryParams: params,
    ) as List<dynamic>;
    return data
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Why: Loads all product categories for chips, CategoriesScreen, and Admin dropdowns.
  Future<List<CategoryModel>> fetchAllCategories() async {
    final data = await _apiClient.get('/categories') as List<dynamic>;
    return data
        .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // --- Admin product CRUD ---

  // Why: Creates a new product record on the server (admin-only endpoint).
  Future<ProductModel> addProduct(ProductModel product) async {
    final data = await _apiClient.post(
      '/admin/products',
      body: product.toJson(),
    ) as Map<String, dynamic>;
    return ProductModel.fromJson(data);
  }

  // Why: Updates an existing product's details, price, or stock level.
  Future<ProductModel> updateProduct(ProductModel product) async {
    final data = await _apiClient.put(
      '/admin/products/${product.productId}',
      body: product.toJson(),
    ) as Map<String, dynamic>;
    return ProductModel.fromJson(data);
  }

  // Why: Deletes a product permanently from the catalog.
  Future<void> deleteProduct(String productId) async {
    await _apiClient.delete('/admin/products/$productId');
  }

  // --- Admin category CRUD ---

  // Why: Adds a new storefront category (admin-only endpoint).
  Future<CategoryModel> addCategory(CategoryModel category) async {
    final data = await _apiClient.post(
      '/admin/categories',
      body: category.toJson(),
    ) as Map<String, dynamic>;
    return CategoryModel.fromJson(data);
  }

  // Why: Updates an existing category's name, description, or image URL.
  Future<CategoryModel> updateCategory(CategoryModel category) async {
    final data = await _apiClient.put(
      '/admin/categories/${category.categoryId}',
      body: category.toJson(),
    ) as Map<String, dynamic>;
    return CategoryModel.fromJson(data);
  }

  // Why: Deletes a category from the server.
  Future<void> deleteCategory(String categoryId) async {
    await _apiClient.delete('/admin/categories/$categoryId');
  }
}
