import 'package:my_flutter_app/models/payment_model.dart';
import 'package:my_flutter_app/services/api_client.dart';

// Why: Coordinates payment initiation, gateway verification, and storing
// transaction records on the backend separately from checkout UI logic.
class PaymentService {
  final ApiClient _apiClient;

  PaymentService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  // Why: Initiates a payment intent/order with the backend payment gateway.
  Future<Map<String, dynamic>> initiatePayment({
    required String orderId,
    required String userId,
    required double amount,
    required String paymentMethod,
  }) async {
    final data = await _apiClient.post(
      '/payments/initiate',
      body: {
        'orderId': orderId,
        'userId': userId,
        'amount': amount,
        'paymentMethod': paymentMethod,
      },
    ) as Map<String, dynamic>;
    return data;
  }

  // Why: Confirms payment authenticity with the server after gateway callback.
  Future<bool> verifyPayment({
    required String paymentId,
    required String transactionId,
  }) async {
    final data = await _apiClient.post(
      '/payments/verify',
      body: {
        'paymentId': paymentId,
        'transactionId': transactionId,
      },
    ) as Map<String, dynamic>;
    return data['verified'] as bool? ?? false;
  }

  // Why: Saves the completed or pending payment record linked to an order.
  Future<PaymentModel> recordPayment(PaymentModel payment) async {
    final data = await _apiClient.post(
      '/payments',
      body: payment.toJson(),
    ) as Map<String, dynamic>;
    return PaymentModel.fromJson(data);
  }

  // Why: Fetches a single payment record by ID for displaying order receipts.
  Future<PaymentModel> fetchPaymentById(String paymentId) async {
    final data =
        await _apiClient.get('/payments/$paymentId') as Map<String, dynamic>;
    return PaymentModel.fromJson(data);
  }
}
