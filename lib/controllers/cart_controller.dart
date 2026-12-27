import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/models/cart_item_model.dart';
import 'package:my_flutter_app/models/cart_model.dart';
import 'package:my_flutter_app/models/product_model.dart';

// Why: Keeps cart items reactive across Home, Product Detail, Cart, and Checkout
// so badge counts and totals stay synchronized everywhere.
class CartController extends ChangeNotifier {
  final List<CartItemModel> _items = [];
  static const String _cartId = 'CART001';

  // Why: Wraps current items in CartModel so screens reuse totalAmount/totalItems.
  CartModel cartForUser(String userId) {
    return CartModel(
      cartId: _cartId,
      userId: userId,
      items: List.unmodifiable(_items),
    );
  }

  List<CartItemModel> get items => List.unmodifiable(_items);
  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalAmount => _items.fold(0, (sum, item) => sum + item.subtotal);
  bool get isEmpty => _items.isEmpty;

  // Why: Adds a product to the cart or increments its quantity if already present.
  void addToCart(ProductModel product, {int quantity = 1}) {
    if (product.stock <= 0 || quantity <= 0) return;

    final index = _items.indexWhere((i) => i.productId == product.productId);
    if (index != -1) {
      final existing = _items[index];
      final nextQty = (existing.quantity + quantity).clamp(1, product.stock);
      _items[index] = existing.copyWith(quantity: nextQty);
    } else {
      _items.add(
        CartItemModel(
          itemId: 'CI_${DateTime.now().microsecondsSinceEpoch}',
          cartId: _cartId,
          productId: product.productId,
          productName: product.name,
          imageUrl: product.imageUrl,
          price: product.price,
          quantity: quantity.clamp(1, product.stock),
        ),
      );
    }
    notifyListeners();
  }

  // Why: Increments an item's quantity from the Cart screen.
  void increaseQuantity(String itemId, {int? maxStock}) {
    final index = _items.indexWhere((i) => i.itemId == itemId);
    if (index == -1) return;
    final current = _items[index];
    if (maxStock != null && current.quantity >= maxStock) return;
    _items[index] = current.copyWith(quantity: current.quantity + 1);
    notifyListeners();
  }

  // Why: Decrements quantity and removes the line item if it drops below 1.
  void decreaseQuantity(String itemId) {
    final index = _items.indexWhere((i) => i.itemId == itemId);
    if (index == -1) return;
    final current = _items[index];
    if (current.quantity <= 1) {
      _items.removeAt(index);
    } else {
      _items[index] = current.copyWith(quantity: current.quantity - 1);
    }
    notifyListeners();
  }

  // Why: Removes an item completely when the user taps the delete icon.
  void removeItem(String itemId) {
    _items.removeWhere((i) => i.itemId == itemId);
    notifyListeners();
  }

  // Why: Clears the cart immediately after an order is successfully placed.
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
