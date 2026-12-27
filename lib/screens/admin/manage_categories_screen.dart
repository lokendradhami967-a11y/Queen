import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/models/category_model.dart';

// Why: Enables admins to add, edit, and delete storefront categories directly
// via AdminController so customer filters stay synchronized.
class ManageCategoriesScreen extends StatelessWidget {
  const ManageCategoriesScreen({super.key});

  Future<void> _showCategoryDialog(
    BuildContext context, {
    CategoryModel? existing,
  }) async {
    final appState = AppStateScope.of(context);
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(existing == null ? 'Add Category' : 'Edit Category'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Category Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descCtrl,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Category name is required.')),
                );
                return;
              }

              final category = CategoryModel(
                categoryId: existing?.categoryId ??
                    'CAT_${DateTime.now().millisecondsSinceEpoch}',
                name: nameCtrl.text.trim(),
                description: descCtrl.text.trim(),
                imageUrl: existing?.imageUrl ?? '',
              );

              if (existing == null) {
                appState.admin.addCategory(category);
              } else {
                appState.admin.updateCategory(category);
              }
              Navigator.pop(dialogContext);
            },
            child: Text(existing == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final categories = appState.products.categories;

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Categories')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        onPressed: () => _showCategoryDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Category'),
      ),
      body: categories.isEmpty
          ? const Center(child: Text('No categories yet.'))
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 90),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final count = appState.products
                    .productsByCategory(category.categoryId)
                    .length;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppTheme.backgroundColor,
                      child: const Icon(
                        Icons.category_outlined,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    title: Text(
                      category.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${category.description.isEmpty ? 'No description' : category.description}\n$count products',
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _showCategoryDialog(
                            context,
                            existing: category,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () => appState.admin
                              .deleteCategory(category.categoryId),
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
