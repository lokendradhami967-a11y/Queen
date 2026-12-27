// Why: Centralizing shared strings and status constants prevents typos and
// keeps customer screens, admin screens, and controllers in sync.
class AppConstants {
  // Why: Base URL placeholder for when the app connects to a Node.js REST API.
  static const String baseUrl = 'http://localhost:3000/api';

  // Why: App display name shared across headers and auth screens.
  static const String appName = 'Queen';

  // Why: Role constants distinguish customer accounts from admin accounts.
  static const String roleCustomer = 'customer';
  static const String roleAdmin = 'admin';

  // Why: Order status constants ensure consistent status checks and badges.
  static const String orderPending = 'pending';
  static const String orderConfirmed = 'confirmed';
  static const String orderShipped = 'shipped';
  static const String orderDelivered = 'delivered';
  static const String orderCancelled = 'cancelled';

  static const List<String> allOrderStatuses = [
    orderPending,
    orderConfirmed,
    orderShipped,
    orderDelivered,
    orderCancelled,
  ];

  // Why: Payment status constants standardize mock and future gateway results.
  static const String paymentPending = 'pending';
  static const String paymentCompleted = 'completed';
  static const String paymentFailed = 'failed';
  static const String paymentRefunded = 'refunded';

  // Why: Predefined payment options keep checkout selection uniform.
  static const String methodCod = 'Cash on Delivery';
  static const String methodUpi = 'UPI';
  static const String methodCard = 'Credit / Debit Card';

  static const List<String> paymentMethods = [
    methodCod,
    methodUpi,
    methodCard,
  ];
}
