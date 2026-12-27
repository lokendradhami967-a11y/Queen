import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/models/product_model.dart';

// Why: Enables admins to create, edit, and delete products with changes
// immediately reflected in the customer storefront.
class ManageProductsScreen extends StatelessWidget {
  const ManageProductsScreen({super.key});

  // Why: Shared dialog handles both adding a new product and editing an existing one.
  Future<void> _showProductDialog(
    BuildContext context, {
    ProductModel? existing,
  }) async {
    final appState = AppStateScope.of(context);
    final categories = appState.products.categories;

    if (categories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add a category first.')),
      );
      return;
    }

    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final priceCtrl = TextEditingController(
      text: existing != null ? existing.price.toStringAsFixed(0) : '',
    );
    final stockCtrl = TextEditingController(
      text: existing != null ? '${existing.stock}' : '',
    );
    String selectedCatId = existing?.categoryId ?? categories.first.categoryId;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add Product' : 'Edit Product'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Product Name'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: selectedCatId,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: categories
                      .map(
                        (c) => DropdownMenuItem(
                          value: c.categoryId,
                          child: Text(c.name),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setDialogState(() => selectedCatId = val);
                    }
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: priceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Price (₹)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: stockCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Stock'),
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
                final price = double.tryParse(priceCtrl.text.trim());
                final stock = int.tryParse(stockCtrl.text.trim());
                if (nameCtrl.text.trim().isEmpty ||
                    price == null ||
                    stock == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Enter a valid name, numeric price, and stock.'),
                    ),
                  );
                  return;
                }

                final product = ProductModel(
                  productId: existing?.productId ??
                      'P_${DateTime.now().millisecondsSinceEpoch}',
                  categoryId: selectedCatId,
                  name: nameCtrl.text.trim(),
                  description: descCtrl.text.trim(),
                  price: price,
                  stock: stock,
                  imageUrl: existing?.imageUrl ?? '',
                );

                if (existing == null) {
                  appState.admin.addProduct(product);
                } else {
                  appState.admin.updateProduct(product);
                }
                Navigator.pop(dialogContext);
              },
              child: Text(existing == null ? 'Add' : 'Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final products = appState.products.products;

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Products')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        onPressed: () => _showProductDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
      body: products.isEmpty
          ? const Center(child: Text('No products in catalog.'))
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 90),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final catName =
                    appState.products.categoryNameById(product.categoryId);

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppTheme.backgroundColor,
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '$catName • ₹${product.price.toStringAsFixed(0)} • Stock: ${product.stock}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _showProductDialog(
                            context,
                            existing: product,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () =>
                              appState.admin.deleteProduct(product.productId),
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
