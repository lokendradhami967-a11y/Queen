import 'package:flutter/foundation.dart';

// Why: Defines a lightweight notification record for order and payment updates
// so the app can track alerts locally now and swap in FCM/local notifications later.
class AppNotification {
  final String id;
  final String title;
  final String message;
  final DateTime createdAt;

  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.createdAt,
  });
}

// Why: Centralizes notification initialization and event handling for order and
// payment status updates without coupling screens to a specific push provider.
class NotificationService {
  bool _isInitialized = false;
  final List<AppNotification> _history = [];

  bool get isInitialized => _isInitialized;
  List<AppNotification> get history => List.unmodifiable(_history);

  // Why: Prepares notification channels/permissions once at app startup.
  Future<void> initialize() async {
    if (_isInitialized) return;
    _isInitialized = true;
    debugPrint('NotificationService initialized.');
  }

  // Why: Records and logs order lifecycle updates (placed, confirmed, shipped, delivered, cancelled).
  void notifyOrderStatus({
    required String orderId,
    required String status,
  }) {
    _record(
      title: 'Order #$orderId Updated',
      message: 'Your order status is now "$status".',
    );
  }

  // Why: Records and logs payment confirmation, failure, or refund events.
  void notifyPaymentStatus({
    required String orderId,
    required String paymentStatus,
  }) {
    _record(
      title: 'Payment $paymentStatus',
      message: 'Payment for Order #$orderId is $paymentStatus.',
    );
  }

  // Why: Stores each notification in memory so an inbox UI can display history later.
  void _record({required String title, required String message}) {
    final notification = AppNotification(
      id: 'NOTIF_${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      message: message,
      createdAt: DateTime.now(),
    );
    _history.insert(0, notification);
    debugPrint('[Notification] ${notification.title}: ${notification.message}');
  }

  // Why: Clears stored notifications on logout to avoid leaking previous user alerts.
  void clearHistory() {
    _history.clear();
  }
}
