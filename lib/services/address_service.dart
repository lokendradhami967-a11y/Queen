import 'package:my_flutter_app/models/address_model.dart';
import 'package:my_flutter_app/services/api_client.dart';

// Why: Handles remote CRUD operations for customer delivery addresses,
// including latitude/longitude fields for future map-picker integration.
class AddressService {
  final ApiClient _apiClient;

  AddressService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  // Why: Loads all saved delivery addresses belonging to the specified user.
  Future<List<AddressModel>> fetchAddresses(String userId) async {
    final data = await _apiClient.get('/addresses/$userId') as List<dynamic>;
    return data
        .map((json) => AddressModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Why: Persists a new delivery address including optional GPS coordinates.
  Future<AddressModel> addAddress(AddressModel address) async {
    final data = await _apiClient.post(
      '/addresses',
      body: address.toJson(),
    ) as Map<String, dynamic>;
    return AddressModel.fromJson(data);
  }

  // Why: Updates an existing saved address on the server.
  Future<AddressModel> updateAddress(AddressModel address) async {
    final data = await _apiClient.put(
      '/addresses/${address.addressId}',
      body: address.toJson(),
    ) as Map<String, dynamic>;
    return AddressModel.fromJson(data);
  }

  // Why: Deletes a saved address by its ID.
  Future<void> deleteAddress(String addressId) async {
    await _apiClient.delete('/addresses/$addressId');
  }
}
