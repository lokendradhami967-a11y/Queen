import 'package:my_flutter_app/models/cart_item_model.dart';
import 'package:my_flutter_app/models/cart_model.dart';
import 'package:my_flutter_app/services/api_client.dart';

// Why: Syncs the customer's shopping cart and line items with the backend API
// so cart contents persist across app restarts and devices.
class CartService {
  final ApiClient _apiClient;

  CartService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  // Why: Loads the user's current cart along with all nested CartItemModel records.
  Future<CartModel> getCart(String userId) async {
    final data = await _apiClient.get('/cart/$userId') as Map<String, dynamic>;
    return CartModel.fromJson(data);
  }

  // Why: Adds a product line item to the user's remote cart and returns the updated item.
  Future<CartItemModel> addItem({
    required String userId,
    required CartItemModel item,
  }) async {
    final data = await _apiClient.post(
      '/cart/$userId/items',
      body: item.toJson(),
    ) as Map<String, dynamic>;
    return CartItemModel.fromJson(data);
  }

  // Why: Updates quantity for an existing cart item when the user taps + or -.
  Future<CartItemModel> updateItemQuantity({
    required String userId,
    required String itemId,
    required int quantity,
  }) async {
    final data = await _apiClient.put(
      '/cart/$userId/items/$itemId',
      body: {'quantity': quantity},
    ) as Map<String, dynamic>;
    return CartItemModel.fromJson(data);
  }

  // Why: Deletes a single line item from the user's remote cart.
  Future<void> removeItem({
    required String userId,
    required String itemId,
  }) async {
    await _apiClient.delete('/cart/$userId/items/$itemId');
  }

  // Why: Empties all items from the user's cart after a successful checkout.
  Future<void> clearCart(String userId) async {
    await _apiClient.delete('/cart/$userId');
  }
}
