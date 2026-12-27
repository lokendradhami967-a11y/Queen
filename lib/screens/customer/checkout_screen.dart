import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/core/routes.dart';
import 'package:my_flutter_app/core/theme.dart';

// Why: Guides the customer through delivery address selection, payment method
// choice, order summary review, and placing an order connected to controllers.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedPaymentMethod = AppConstants.methodCod;

  // Why: Validates address and cart, processes mock payment, reduces stock,
  // creates the order, clears the cart, and navigates to Orders.
  void _placeOrder() {
    final appState = AppStateScope.of(context);
    final selectedAddress = appState.addresses.selectedAddress;

    if (appState.cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your cart is empty.')),
      );
      return;
    }

    if (selectedAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add a delivery address first.')),
      );
      return;
    }

    final userId = appState.auth.currentUser?.userId ?? 'USER001';
    final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch % 100000}';
    final total = appState.cart.totalAmount;

    final payment = appState.payments.processPayment(
      orderId: orderId,
      userId: userId,
      amount: total,
      paymentMethod: _selectedPaymentMethod,
    );

    final itemsToOrder = List.of(appState.cart.items);
    appState.orders.placeOrder(
      userId: userId,
      cartItems: itemsToOrder,
      addressId: selectedAddress.addressId,
      paymentId: payment.id,
      totalAmount: total,
      orderId: orderId,
    );

    // Why: Reduce inventory stock for each ordered product.
    for (final item in itemsToOrder) {
      appState.products.decreaseStock(item.productId, item.quantity);
    }

    appState.cart.clearCart();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order #$orderId placed successfully!')),
    );

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.orders,
      ModalRoute.withName(AppRoutes.home),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final address = appState.addresses.selectedAddress;
    final items = appState.cart.items;
    final total = appState.cart.totalAmount;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: items.isEmpty
          ? const Center(
              child: Text(
                'No items to check out.',
                style: TextStyle(color: AppTheme.textMuted),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Why: Delivery address section lets users verify or change destination.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Delivery Address',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRoutes.addresses),
                        child: Text(address == null ? 'Add Address' : 'Change'),
                      ),
                    ],
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: address == null
                          ? const Text(
                              'No delivery address selected.',
                              style: TextStyle(color: AppTheme.textMuted),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  address.fullName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(address.formattedAddress),
                                const SizedBox(height: 4),
                                Text(
                                  'Phone: ${address.phone}',
                                  style: const TextStyle(
                                    color: AppTheme.textMuted,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Why: Payment selection supports COD, UPI, and Card options.
                  const Text(
                    'Payment Method',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: RadioGroup<String>(
                      groupValue: _selectedPaymentMethod,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedPaymentMethod = value);
                        }
                      },
                      child: Column(
                        children: AppConstants.paymentMethods
                            .map(
                              (method) => RadioListTile<String>(
                                value: method,
                                activeColor: AppTheme.primaryColor,
                                title: Text(method),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Why: Final order summary lets users double-check items and total.
                  const Text(
                    'Order Summary',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          ...items.map(
                            (item) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.productName} × ${item.quantity}',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Text(
                                    '₹${item.subtotal.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Grand Total',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '₹${total.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _placeOrder,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: Text('Place Order • ₹${total.toStringAsFixed(2)}'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
