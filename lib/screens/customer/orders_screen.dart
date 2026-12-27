import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/widgets/status_badge.dart';

// Why: Lists customer order history with live status badges, itemized previews,
// and the ability to cancel orders that are still pending.
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final orders = appState.orders.orders;

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: orders.isEmpty
          ? const Center(
              child: Text(
                'You have not placed any orders yet.',
                style: TextStyle(color: AppTheme.textMuted, fontSize: 15),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final canCancel = order.status == AppConstants.orderPending;
                final payment = appState.payments.paymentById(order.paymentId);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Why: Header shows order ID and live StatusBadge side by side.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Order #${order.id}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15.5,
                              ),
                            ),
                            StatusBadge(status: order.status),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Placed on ${_formatDate(order.orderDate)}'
                          '${payment != null ? ' • ${payment.paymentMethod}' : ''}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.textMuted,
                          ),
                        ),
                        const Divider(height: 20),

                        // Why: Line-item breakdown lets customers confirm every ordered product.
                        ...order.items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${item.productName} × ${item.quantity}',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Text('₹${item.subtotal.toStringAsFixed(2)}'),
                              ],
                            ),
                          ),
                        ),
                        const Divider(height: 20),

                        // Why: Footer displays total amount and optional cancel button.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total: ₹${order.totalAmount.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15.5,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            if (canCancel)
                              TextButton(
                                onPressed: () {
                                  appState.orders.updateOrderStatus(
                                    order.id,
                                    AppConstants.orderCancelled,
                                  );
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.red,
                                ),
                                child: const Text('Cancel Order'),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
