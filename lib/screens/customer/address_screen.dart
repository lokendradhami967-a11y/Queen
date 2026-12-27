import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/models/address_model.dart';

// Why: Allows customers to view, select, add, edit, and delete saved delivery
// addresses so checkout stays fast and error-free.
class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  // Why: Reusable modal dialog handles both creating and editing an address.
  Future<void> _showAddressDialog(
    BuildContext context, {
    AddressModel? existing,
  }) async {
    final appState = AppStateScope.of(context);
    final nameCtrl = TextEditingController(text: existing?.fullName ?? '');
    final phoneCtrl = TextEditingController(text: existing?.phone ?? '');
    final houseCtrl = TextEditingController(text: existing?.houseNumber ?? '');
    final streetCtrl = TextEditingController(text: existing?.street ?? '');
    final cityCtrl = TextEditingController(text: existing?.city ?? '');
    final stateCtrl = TextEditingController(text: existing?.state ?? '');
    final pincodeCtrl = TextEditingController(text: existing?.pincode ?? '');

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(existing == null ? 'Add Address' : 'Edit Address'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone Number'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: houseCtrl,
                decoration:
                    const InputDecoration(labelText: 'House / Flat Number'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: streetCtrl,
                decoration: const InputDecoration(labelText: 'Street / Area'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: cityCtrl,
                decoration: const InputDecoration(labelText: 'City'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: stateCtrl,
                decoration: const InputDecoration(labelText: 'State'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: pincodeCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Pincode'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty ||
                  phoneCtrl.text.trim().isEmpty ||
                  houseCtrl.text.trim().isEmpty ||
                  cityCtrl.text.trim().isEmpty ||
                  pincodeCtrl.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please fill all required address fields.'),
                  ),
                );
                return;
              }

              final model = AddressModel(
                addressId: existing?.addressId ??
                    'ADDR_${DateTime.now().millisecondsSinceEpoch}',
                userId: appState.auth.currentUser?.userId ?? 'USER001',
                fullName: nameCtrl.text.trim(),
                phone: phoneCtrl.text.trim(),
                houseNumber: houseCtrl.text.trim(),
                street: streetCtrl.text.trim(),
                city: cityCtrl.text.trim(),
                state: stateCtrl.text.trim(),
                pincode: pincodeCtrl.text.trim(),
                latitude: existing?.latitude ?? 0.0,
                longitude: existing?.longitude ?? 0.0,
              );

              if (existing == null) {
                appState.addresses.addAddress(model);
              } else {
                appState.addresses.updateAddress(model);
              }
              Navigator.pop(dialogContext);
            },
            child: Text(existing == null ? 'Save' : 'Update'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final addresses = appState.addresses.addresses;
    final selectedId = appState.addresses.selectedAddressId;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Addresses')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        onPressed: () => _showAddressDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Address'),
      ),
      body: addresses.isEmpty
          ? const Center(
              child: Text(
                'No saved addresses. Tap + to add one.',
                style: TextStyle(color: AppTheme.textMuted),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 90),
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                final address = addresses[index];
                final isSelected = address.addressId == selectedId;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: isSelected
                          ? AppTheme.primaryColor
                          : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: ListTile(
                    onTap: () =>
                        appState.addresses.selectAddress(address.addressId),
                    leading: Icon(
                      isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: AppTheme.primaryColor,
                    ),
                    title: Text(
                      address.fullName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${address.formattedAddress}\nPhone: ${address.phone}',
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _showAddressDialog(
                            context,
                            existing: address,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () => appState.addresses
                              .deleteAddress(address.addressId),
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
