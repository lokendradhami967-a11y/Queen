import 'package:my_flutter_app/models/order_model.dart';
import 'package:my_flutter_app/services/api_client.dart';

// Why: Manages order placement, customer order history, tracking, and admin
// fulfillment status updates against the backend REST API.
class OrderService {
  final ApiClient _apiClient;

  OrderService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  // Why: Submits a finalized OrderModel during checkout and returns the saved order.
  Future<OrderModel> placeOrder(OrderModel order) async {
    final data = await _apiClient.post(
      '/orders',
      body: order.toJson(),
    ) as Map<String, dynamic>;
    return OrderModel.fromJson(data);
  }

  // Why: Fetches order history for a single customer on OrdersScreen.
  Future<List<OrderModel>> fetchUserOrders(String userId) async {
    final data = await _apiClient.get('/orders/user/$userId') as List<dynamic>;
    return data
        .map((json) => OrderModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Why: Fetches every order across all customers for Admin's ManageOrdersScreen.
  Future<List<OrderModel>> fetchAllOrders() async {
    final data = await _apiClient.get('/admin/orders') as List<dynamic>;
    return data
        .map((json) => OrderModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Why: Retrieves live status details for tracking a specific order by ID.
  Future<OrderModel> trackOrder(String orderId) async {
    final data = await _apiClient.get('/orders/$orderId') as Map<String, dynamic>;
    return OrderModel.fromJson(data);
  }

  // Why: Updates order fulfillment status (pending -> confirmed -> shipped -> delivered/cancelled).
  Future<OrderModel> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    final data = await _apiClient.put(
      '/admin/orders/$orderId/status',
      body: {'status': status},
    ) as Map<String, dynamic>;
    return OrderModel.fromJson(data);
  }
}
