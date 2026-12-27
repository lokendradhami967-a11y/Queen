import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/routes.dart';
import 'package:my_flutter_app/core/theme.dart';

// Why: Displays live categories from ProductController so admin additions and
// edits immediately reflect in the customer app. Tapping a category filters the
// Home screen catalog directly.
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  // Why: Maps known category names to intuitive icons for visual scanning.
  IconData _iconForCategory(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('dress')) return Icons.checkroom;
    if (lower.contains('saree')) return Icons.woman;
    if (lower.contains('shoe') || lower.contains('sandal')) {
      return Icons.ice_skating;
    }
    if (lower.contains('jewel')) return Icons.diamond_outlined;
    if (lower.contains('bag')) return Icons.shopping_bag_outlined;
    if (lower.contains('makeup') || lower.contains('cream')) {
      return Icons.brush_outlined;
    }
    if (lower.contains('perfume')) return Icons.spa_outlined;
    if (lower.contains('watch')) return Icons.watch_outlined;
    return Icons.category_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final categories = appState.products.categories;

    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: categories.isEmpty
          ? const Center(
              child: Text(
                'No categories available yet.',
                style: TextStyle(color: AppTheme.textMuted),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final productCount = appState.products
                      .productsByCategory(category.categoryId)
                      .length;

                  return Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      // Why: Selects this category in ProductController and returns
                      // to Home so users see matching products immediately.
                      onTap: () {
                        appState.products.selectCategory(category.categoryId);
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoutes.home,
                          (route) => false,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor
                                    .withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _iconForCategory(category.name),
                                size: 34,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              category.name,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$productCount items',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
