import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/routes.dart';
import 'package:my_flutter_app/core/theme.dart';

// Why: Central hub for store administrators summarizing live KPIs and linking
// directly to product, category, and order management screens.
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppTheme.primaryColor, size: 28),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              appState.auth.logout();
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.loginSignup,
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Store Overview',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Why: Live stats pull directly from shared controllers so changes appear instantly.
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.25,
              children: [
                _buildStatCard(
                  'Products',
                  '${appState.products.products.length}',
                  Icons.inventory_2_outlined,
                ),
                _buildStatCard(
                  'Categories',
                  '${appState.products.categories.length}',
                  Icons.category_outlined,
                ),
                _buildStatCard(
                  'Orders',
                  '${appState.orders.orders.length}',
                  Icons.receipt_long_outlined,
                ),
                _buildStatCard(
                  'Revenue',
                  '₹${appState.orders.totalRevenue.toStringAsFixed(0)}',
                  Icons.currency_rupee,
                ),
              ],
            ),
            const SizedBox(height: 22),

            const Text(
              'Manage Store',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Why: Quick navigation cards route to each admin CRUD workflow.
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.inventory_2_outlined,
                        color: AppTheme.primaryColor),
                    title: const Text('Manage Products'),
                    subtitle: const Text('Add, edit, or delete catalog items'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.manageProducts),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.category_outlined,
                        color: AppTheme.primaryColor),
                    title: const Text('Manage Categories'),
                    subtitle: const Text('Organize storefront categories'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.pushNamed(
                        context, AppRoutes.manageCategories),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.local_shipping_outlined,
                        color: AppTheme.primaryColor),
                    title: const Text('Manage Orders'),
                    subtitle: const Text('Review and update order statuses'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.manageOrders),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Why: Allows admins to preview the customer storefront with their live edits.
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.home),
                icon: const Icon(Icons.storefront_outlined),
                label: const Text('View Customer Store'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
