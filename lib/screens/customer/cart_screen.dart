import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/routes.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/widgets/cart_item_tile.dart';

// Why: Displays live items from CartController with working quantity steppers,
// remove actions, total calculation, and checkout navigation. Fixes the earlier
// CartItemModel parameter error ('id' -> 'itemId') by reading real cart state.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final userId = appState.auth.currentUser?.userId ?? 'GUEST';
    final cart = appState.cart.cartForUser(userId);

    return Scaffold(
      appBar: AppBar(title: Text('My Cart (${cart.totalItems})')),
      body: cart.items.isEmpty
          // Why: Friendly empty state guides users back to browse products.
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 72,
                      color: AppTheme.primaryColor.withValues(alpha: 0.45),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Your cart is empty!',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Explore our latest collection and add items you love.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(
                        context,
                        AppRoutes.home,
                        (route) => false,
                      ),
                      child: const Text('Start Shopping'),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                // Why: Scrollable list reuses CartItemTile for every item in the cart.
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      final productMatch = appState.products.products
                          .where((p) => p.productId == item.productId);
                      final maxStock = productMatch.isNotEmpty
                          ? productMatch.first.stock
                          : null;

                      return CartItemTile(
                        item: item,
                        onIncrease: () => appState.cart
                            .increaseQuantity(item.itemId, maxStock: maxStock),
                        onDecrease: () =>
                            appState.cart.decreaseQuantity(item.itemId),
                        onRemove: () => appState.cart.removeItem(item.itemId),
                      );
                    },
                  ),
                ),

                // Why: Pinned summary bar keeps total price and checkout button reachable.
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total (${cart.totalItems} items)',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '₹${cart.totalAmount.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 20,
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pushNamed(
                              context,
                              AppRoutes.checkout,
                            ),
                            child: const Text('Proceed to Checkout'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
