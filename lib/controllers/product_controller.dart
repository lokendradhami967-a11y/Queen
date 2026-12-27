import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/models/category_model.dart';
import 'package:my_flutter_app/models/product_model.dart';

// Why: Centralizes catalog browsing, search, category filtering, and admin
// CRUD operations so customer and admin screens always show live data.
class ProductController extends ChangeNotifier {
  // Why: Initial sample categories tailored to the Queen fashion & beauty store.
  final List<CategoryModel> _categories = [
    const CategoryModel(
      categoryId: 'CAT01',
      name: 'Dresses',
      description: 'Floral, party, and casual dresses for every occasion.',
      imageUrl: '',
    ),
    const CategoryModel(
      categoryId: 'CAT02',
      name: 'Sarees',
      description: 'Silk, georgette, and designer ethnic sarees.',
      imageUrl: '',
    ),
    const CategoryModel(
      categoryId: 'CAT03',
      name: 'Shoes',
      description: 'Heels, sneakers, flats, and festive sandals.',
      imageUrl: '',
    ),
    const CategoryModel(
      categoryId: 'CAT04',
      name: 'Jewellery',
      description: 'Earrings, necklaces, bangles, and statement sets.',
      imageUrl: '',
    ),
    const CategoryModel(
      categoryId: 'CAT05',
      name: 'Bags',
      description: 'Totes, clutches, crossbody bags, and backpacks.',
      imageUrl: '',
    ),
    const CategoryModel(
      categoryId: 'CAT06',
      name: 'Makeup',
      description: 'Lipsticks, palettes, skincare creams, and kits.',
      imageUrl: '',
    ),
  ];

  // Why: Realistic starter products let the user browse, search, filter, and
  // test cart/checkout flows immediately without needing a backend server.
  final List<ProductModel> _products = [
    const ProductModel(
      productId: 'P001',
      categoryId: 'CAT01',
      name: 'Blush Floral Midi Dress',
      description:
          'Lightweight breathable cotton midi dress with delicate pastel floral prints and a flattering A-line silhouette.',
      price: 1299,
      stock: 15,
      imageUrl: '',
    ),
    const ProductModel(
      productId: 'P002',
      categoryId: 'CAT03',
      name: 'Rose Gold Block Heels',
      description:
          'Cushioned block heels crafted for all-day comfort at weddings, parties, and evening outings.',
      price: 1499,
      stock: 8,
      imageUrl: '',
    ),
    const ProductModel(
      productId: 'P003',
      categoryId: 'CAT02',
      name: 'Pastel Organza Saree',
      description:
          'Elegant hand-embroidered organza saree with a soft sheen and matching unstitched blouse piece.',
      price: 2499,
      stock: 6,
      imageUrl: '',
    ),
    const ProductModel(
      productId: 'P004',
      categoryId: 'CAT04',
      name: 'Pearl Drop Earrings',
      description:
          'Classic freshwater pearl drop earrings finished with hypoallergenic gold-toned hooks.',
      price: 599,
      stock: 25,
      imageUrl: '',
    ),
    const ProductModel(
      productId: 'P005',
      categoryId: 'CAT05',
      name: 'Quilted Pink Crossbody Bag',
      description:
          'Compact faux-leather crossbody bag with gold chain strap and organized interior pockets.',
      price: 1199,
      stock: 12,
      imageUrl: '',
    ),
    const ProductModel(
      productId: 'P006',
      categoryId: 'CAT06',
      name: 'Velvet Matte Lipstick Kit',
      description:
          'Set of 4 long-lasting hydrating matte lipsticks in rose, mauve, berry, and nude shades.',
      price: 899,
      stock: 20,
      imageUrl: '',
    ),
    const ProductModel(
      productId: 'P007',
      categoryId: 'CAT01',
      name: 'Ivory Satin Wrap Dress',
      description:
          'Smooth satin wrap dress with tie waist and subtle puff sleeves for effortless elegance.',
      price: 1799,
      stock: 0,
      imageUrl: '',
    ),
    const ProductModel(
      productId: 'P008',
      categoryId: 'CAT03',
      name: 'Pearl Embellished Flats',
      description:
          'Comfortable slip-on festive flats adorned with delicate faux pearls.',
      price: 799,
      stock: 18,
      imageUrl: '',
    ),
  ];

  String _searchQuery = '';
  String? _selectedCategoryId;

  List<CategoryModel> get categories => List.unmodifiable(_categories);
  List<ProductModel> get products => List.unmodifiable(_products);
  String get searchQuery => _searchQuery;
  String? get selectedCategoryId => _selectedCategoryId;

  // Why: Combines search query and selected category chip into one filtered list.
  List<ProductModel> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    return _products.where((product) {
      final matchesCategory = _selectedCategoryId == null ||
          product.categoryId == _selectedCategoryId;
      final matchesQuery = query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  // Why: Updates search state and triggers UI rebuild on the Home screen.
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Why: Filters products by category; passing null resets to "All".
  void selectCategory(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  // Why: Looks up a category name for displaying labels on product/admin cards.
  String categoryNameById(String categoryId) {
    final match = _categories.where((c) => c.categoryId == categoryId);
    return match.isNotEmpty ? match.first.name : 'General';
  }

  // Why: Returns products belonging to a specific category (used by CategoriesScreen).
  List<ProductModel> productsByCategory(String categoryId) {
    return _products.where((p) => p.categoryId == categoryId).toList();
  }

  // Why: Reduces stock after an order is placed so inventory stays accurate.
  void decreaseStock(String productId, int quantity) {
    final index = _products.indexWhere((p) => p.productId == productId);
    if (index == -1) return;
    final current = _products[index];
    final nextStock = (current.stock - quantity).clamp(0, current.stock);
    _products[index] = current.copyWith(stock: nextStock);
    notifyListeners();
  }

  // --- Admin product CRUD ---

  void addProduct(ProductModel product) {
    _products.insert(0, product);
    notifyListeners();
  }

  void updateProduct(ProductModel updated) {
    final index = _products.indexWhere((p) => p.productId == updated.productId);
    if (index == -1) return;
    _products[index] = updated;
    notifyListeners();
  }

  void deleteProduct(String productId) {
    _products.removeWhere((p) => p.productId == productId);
    notifyListeners();
  }

  // --- Admin category CRUD ---

  void addCategory(CategoryModel category) {
    _categories.add(category);
    notifyListeners();
  }

  void updateCategory(CategoryModel updated) {
    final index =
        _categories.indexWhere((c) => c.categoryId == updated.categoryId);
    if (index == -1) return;
    _categories[index] = updated;
    notifyListeners();
  }

  void deleteCategory(String categoryId) {
    _categories.removeWhere((c) => c.categoryId == categoryId);
    if (_selectedCategoryId == categoryId) {
      _selectedCategoryId = null;
    }
    notifyListeners();
  }
}
