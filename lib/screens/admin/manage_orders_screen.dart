import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/widgets/status_badge.dart';

// Why: Lets admins monitor every customer order and update its fulfillment
// status live using StatusBadge and AdminController.
class ManageOrdersScreen extends StatelessWidget {
  const ManageOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final orders = appState.orders.orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Orders')),
      body: orders.isEmpty
          ? const Center(child: Text('No orders placed yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final address = appState.addresses.addressById(order.addressId);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                        const SizedBox(height: 6),
                        Text(
                          'Items: ${order.items.length} • Total: ₹${order.totalAmount.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        if (address != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Deliver to: ${address.fullName}, ${address.city}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppTheme.textMuted,
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),

                        // Why: Dropdown lets admins transition an order through any status immediately.
                        Row(
                          children: [
                            const Text(
                              'Update Status:',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: order.status,
                                isDense: true,
                                items: AppConstants.allOrderStatuses
                                    .map(
                                      (status) => DropdownMenuItem(
                                        value: status,
                                        child: Text(
                                          '${status[0].toUpperCase()}${status.substring(1)}',
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (newStatus) {
                                  if (newStatus != null) {
                                    appState.admin.updateOrderStatus(
                                      order.id,
                                      newStatus,
                                    );
                                  }
                                },
                              ),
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
