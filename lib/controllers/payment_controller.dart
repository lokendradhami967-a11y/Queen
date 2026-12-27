import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/models/payment_model.dart';

// Why: Simulates payment processing during checkout and records payment history
// until a real payment gateway (Razorpay/Stripe) is integrated.
class PaymentController extends ChangeNotifier {
  final List<PaymentModel> _payments = [];

  List<PaymentModel> get payments => List.unmodifiable(_payments);

  PaymentModel? paymentById(String paymentId) {
    final match = _payments.where((p) => p.id == paymentId);
    return match.isNotEmpty ? match.first : null;
  }

  // Why: Creates a mock payment record; COD stays pending while online methods
  // are marked completed immediately for smooth demo testing.
  PaymentModel processPayment({
    required String orderId,
    required String userId,
    required double amount,
    required String paymentMethod,
  }) {
    final isCod = paymentMethod == AppConstants.methodCod;
    final payment = PaymentModel(
      id: 'PAY_${DateTime.now().millisecondsSinceEpoch}',
      orderId: orderId,
      userId: userId,
      amount: amount,
      paymentMethod: paymentMethod,
      paymentStatus:
          isCod ? AppConstants.paymentPending : AppConstants.paymentCompleted,
      transactionId: 'TXN${DateTime.now().microsecondsSinceEpoch}',
      paymentDate: DateTime.now(),
    );

    _payments.insert(0, payment);
    notifyListeners();
    return payment;
  }
}
