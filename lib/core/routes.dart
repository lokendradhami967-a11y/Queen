import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/models/product_model.dart';
import 'package:my_flutter_app/screens/admin/admin_dashboard_screen.dart';
import 'package:my_flutter_app/screens/admin/admin_login_screen.dart';
import 'package:my_flutter_app/screens/admin/manage_categories_screen.dart';
import 'package:my_flutter_app/screens/admin/manage_orders_screen.dart';
import 'package:my_flutter_app/screens/admin/manage_products_screen.dart';
import 'package:my_flutter_app/screens/auth/login_signup_screen.dart';
import 'package:my_flutter_app/screens/customer/address_screen.dart';
import 'package:my_flutter_app/screens/customer/cart_screen.dart';
import 'package:my_flutter_app/screens/customer/categories_screen.dart';
import 'package:my_flutter_app/screens/customer/checkout_screen.dart';
import 'package:my_flutter_app/screens/customer/home_screen.dart';
import 'package:my_flutter_app/screens/customer/orders_screen.dart';
import 'package:my_flutter_app/screens/customer/product_detail_screen.dart';

// Why: Centralizes all named routes and argument parsing so navigation stays
// consistent across the app and duplicate/broken route entries are prevented.
class AppRoutes {
  static const String loginSignup = '/login-signup';
  static const String home = '/home';
  static const String categories = '/categories';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orders = '/orders';
  static const String addresses = '/addresses';

  static const String adminLogin = '/admin/login';
  static const String adminDashboard = '/admin/dashboard';
  static const String manageProducts = '/admin/products';
  static const String manageCategories = '/admin/categories';
  static const String manageOrders = '/admin/orders';

  // Why: Standard route table for screens that require no constructor arguments.
  // Removed duplicate 'checkout' and 'manageCategories' keys and unused imports.
  static Map<String, WidgetBuilder> routes = {
    loginSignup: (context) => const LoginSignupScreen(),
    home: (context) => const HomeScreen(),
    categories: (context) => const CategoriesScreen(),
    cart: (context) => const CartScreen(),
    checkout: (context) => const CheckoutScreen(),
    orders: (context) => const OrdersScreen(),
    addresses: (context) => const AddressScreen(),
    adminLogin: (context) => const AdminLoginScreen(),
    adminDashboard: (context) => const AdminDashboardScreen(),
    manageProducts: (context) => const ManageProductsScreen(),
    manageCategories: (context) => const ManageCategoriesScreen(),
    manageOrders: (context) => const ManageOrdersScreen(),
  };

  // Why: Handles routes that need typed arguments (such as ProductModel for
  // ProductDetailScreen), fixing the missing required parameter compile error.
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == productDetail) {
      final product = settings.arguments;
      if (product is ProductModel) {
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ProductDetailScreen(product: product),
        );
      }
      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(child: Text('Product details not found.')),
        ),
      );
    }
    return null;
  }
}
