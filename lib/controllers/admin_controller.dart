import 'package:my_flutter_app/controllers/order_controller.dart';
import 'package:my_flutter_app/controllers/product_controller.dart';
import 'package:my_flutter_app/models/category_model.dart';
import 'package:my_flutter_app/models/product_model.dart';

// Why: Provides a clean facade for admin screens so product, category, and
// order management actions go through one dedicated controller layer.
class AdminController {
  final ProductController productController;
  final OrderController orderController;

  const AdminController({
    required this.productController,
    required this.orderController,
  });

  // Why: Delegates product CRUD to ProductController so customer screens update immediately.
  void addProduct(ProductModel product) => productController.addProduct(product);
  void updateProduct(ProductModel product) => productController.updateProduct(product);
  void deleteProduct(String productId) => productController.deleteProduct(productId);

  // Why: Delegates category CRUD to ProductController to keep filters in sync.
  void addCategory(CategoryModel category) => productController.addCategory(category);
  void updateCategory(CategoryModel category) => productController.updateCategory(category);
  void deleteCategory(String categoryId) => productController.deleteCategory(categoryId);

  // Why: Delegates order status transitions to OrderController.
  void updateOrderStatus(String orderId, String status) =>
      orderController.updateOrderStatus(orderId, status);
}
