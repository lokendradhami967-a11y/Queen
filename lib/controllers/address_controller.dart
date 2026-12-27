import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/models/address_model.dart';

// Why: Manages saved delivery addresses and tracks whichever address is selected
// for checkout so users don't have to re-enter their location on every order.
class AddressController extends ChangeNotifier {
  final List<AddressModel> _addresses = [
    const AddressModel(
      addressId: 'ADDR001',
      userId: 'USER001',
      fullName: 'Priya Sharma',
      phone: '9876543210',
      houseNumber: '12B, Rose Villa',
      street: 'MG Road',
      city: 'Bengaluru',
      state: 'Karnataka',
      pincode: '560001',
      latitude: 12.9716,
      longitude: 77.5946,
    ),
  ];

  String? _selectedAddressId = 'ADDR001';

  List<AddressModel> get addresses => List.unmodifiable(_addresses);
  String? get selectedAddressId => _selectedAddressId;

  // Why: Resolves the currently active address, falling back to the first saved one.
  AddressModel? get selectedAddress {
    if (_addresses.isEmpty) return null;
    final match = _addresses.where((a) => a.addressId == _selectedAddressId);
    return match.isNotEmpty ? match.first : _addresses.first;
  }

  AddressModel? addressById(String addressId) {
    final match = _addresses.where((a) => a.addressId == addressId);
    return match.isNotEmpty ? match.first : null;
  }

  void selectAddress(String addressId) {
    _selectedAddressId = addressId;
    notifyListeners();
  }

  void addAddress(AddressModel address) {
    _addresses.insert(0, address);
    _selectedAddressId = address.addressId;
    notifyListeners();
  }

  void updateAddress(AddressModel updated) {
    final index = _addresses.indexWhere((a) => a.addressId == updated.addressId);
    if (index == -1) return;
    _addresses[index] = updated;
    notifyListeners();
  }

  void deleteAddress(String addressId) {
    _addresses.removeWhere((a) => a.addressId == addressId);
    if (_selectedAddressId == addressId) {
      _selectedAddressId =
          _addresses.isNotEmpty ? _addresses.first.addressId : null;
    }
    notifyListeners();
  }
}
