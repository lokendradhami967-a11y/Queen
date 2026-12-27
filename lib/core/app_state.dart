import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/controllers/address_controller.dart';
import 'package:my_flutter_app/controllers/admin_controller.dart';
import 'package:my_flutter_app/controllers/auth_controller.dart';
import 'package:my_flutter_app/controllers/cart_controller.dart';
import 'package:my_flutter_app/controllers/order_controller.dart';
import 'package:my_flutter_app/controllers/payment_controller.dart';
import 'package:my_flutter_app/controllers/product_controller.dart';

// Why: Bundles all app controllers into one ChangeNotifier so any screen can
// read and react to shared state using built-in Flutter InheritedNotifier—no
// third-party state management package required.
class AppState extends ChangeNotifier {
  final AuthController auth = AuthController();
  final ProductController products = ProductController();
  final CartController cart = CartController();
  final AddressController addresses = AddressController();
  final PaymentController payments = PaymentController();
  final OrderController orders = OrderController();
  late final AdminController admin;

  AppState() {
    admin = AdminController(
      productController: products,
      orderController: orders,
    );

    // Why: Forward updates from every controller so listening screens rebuild
    // whenever auth, catalog, cart, addresses, payments, or orders change.
    auth.addListener(notifyListeners);
    products.addListener(notifyListeners);
    cart.addListener(notifyListeners);
    addresses.addListener(notifyListeners);
    payments.addListener(notifyListeners);
    orders.addListener(notifyListeners);
  }

  @override
  void dispose() {
    auth.removeListener(notifyListeners);
    products.removeListener(notifyListeners);
    cart.removeListener(notifyListeners);
    addresses.removeListener(notifyListeners);
    payments.removeListener(notifyListeners);
    orders.removeListener(notifyListeners);
    auth.dispose();
    products.dispose();
    cart.dispose();
    addresses.dispose();
    payments.dispose();
    orders.dispose();
    super.dispose();
  }
}

// Why: Exposes AppState anywhere in the widget tree via AppStateScope.of(context).
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree.');
    return scope!.notifier!;
  }
}
