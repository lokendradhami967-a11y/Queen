import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/models/cart_item_model.dart';
import 'package:my_flutter_app/models/order_item_model.dart';
import 'package:my_flutter_app/models/order_model.dart';

// Why: Stores customer orders, creates new orders during checkout, and lets
// customers cancel pending orders or admins update fulfillment status.
class OrderController extends ChangeNotifier {
  // Why: Starter sample order helps demonstrate OrdersScreen and ManageOrdersScreen
  // immediately without having to place an order first.
  final List<OrderModel> _orders = [
    OrderModel(
      id: 'ORD1001',
      userId: 'USER001',
      items: const [
        OrderItemModel(
          orderItemId: 'OI001',
          orderId: 'ORD1001',
          productId: 'P001',
          productName: 'Blush Floral Midi Dress',
          imageUrl: '',
          quantity: 1,
          price: 1299,
        ),
        OrderItemModel(
          orderItemId: 'OI002',
          orderId: 'ORD1001',
          productId: 'P004',
          productName: 'Pearl Drop Earrings',
          imageUrl: '',
          quantity: 1,
          price: 599,
        ),
      ],
      totalAmount: 1898,
      status: AppConstants.orderDelivered,
      paymentId: 'PAY1001',
      addressId: 'ADDR001',
      orderDate: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  List<OrderModel> get orders => List.unmodifiable(_orders);

  // Why: Sums revenue excluding cancelled orders for the admin dashboard card.
  double get totalRevenue => _orders
      .where((o) => o.status != AppConstants.orderCancelled)
      .fold(0, (sum, o) => sum + o.totalAmount);

  // Why: Converts active cart items into an immutable OrderModel snapshot.
  OrderModel placeOrder({
    required String userId,
    required List<CartItemModel> cartItems,
    required String addressId,
    required String paymentId,
    required double totalAmount,
    required String orderId,
  }) {
    final orderItems = cartItems
        .map(
          (item) => OrderItemModel(
            orderItemId: 'OI_${DateTime.now().microsecondsSinceEpoch}_${item.productId}',
            orderId: orderId,
            productId: item.productId,
            productName: item.productName,
            imageUrl: item.imageUrl,
            quantity: item.quantity,
            price: item.price,
          ),
        )
        .toList();

    final order = OrderModel(
      id: orderId,
      userId: userId,
      items: orderItems,
      totalAmount: totalAmount,
      status: AppConstants.orderPending,
      paymentId: paymentId,
      addressId: addressId,
      orderDate: DateTime.now(),
    );

    _orders.insert(0, order);
    notifyListeners();
    return order;
  }

  // Why: Allows admins to move orders through fulfillment stages and customers
  // to cancel orders that are still pending.
  void updateOrderStatus(String orderId, String newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    _orders[index] = _orders[index].copyWith(status: newStatus);
    notifyListeners();
  }
}
