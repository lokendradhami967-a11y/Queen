import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/routes.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/models/product_model.dart';

// Why: Shows complete product details, lets users pick a quantity within stock
// limits, and adds items straight to CartController. Uses const constructor to
// satisfy prefer_const_constructors_in_immutables.
class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  Widget _buildProductImage(ProductModel product) {
    final fallback = Container(
      height: 280,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.secondaryColor.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(
        Icons.shopping_bag_rounded,
        size: 86,
        color: AppTheme.primaryColor.withValues(alpha: 0.75),
      ),
    );

    if (product.imageUrl.trim().isEmpty) return fallback;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        product.imageUrl,
        width: double.infinity,
        height: 280,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final product = widget.product;
    final inStock = product.stock > 0;
    final categoryName = appState.products.categoryNameById(product.categoryId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Why: Prominent hero image/placeholder lets users inspect the product clearly.
            _buildProductImage(product),
            const SizedBox(height: 18),

            // Why: Category pill and stock status give quick context before reading details.
            Row(
              children: [
                Chip(label: Text(categoryName)),
                const Spacer(),
                Text(
                  inStock ? '${product.stock} in stock' : 'Out of stock',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: inStock ? Colors.green.shade700 : Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '₹${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 18),

            const Text(
              'Description',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              product.description,
              style: const TextStyle(
                fontSize: 14.5,
                height: 1.5,
                color: AppTheme.textMuted,
              ),
            ),
            const SizedBox(height: 22),

            // Why: Quantity selector respects available stock so users can't over-order.
            if (inStock)
              Row(
                children: [
                  const Text(
                    'Quantity',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: _quantity > 1
                        ? () => setState(() => _quantity--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                    color: AppTheme.primaryColor,
                  ),
                  Text(
                    '$_quantity',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: _quantity < product.stock
                        ? () => setState(() => _quantity++)
                        : null,
                    icon: const Icon(Icons.add_circle_outline),
                    color: AppTheme.primaryColor,
                  ),
                ],
              ),
            const SizedBox(height: 24),

            // Why: Connects directly to CartController and offers a shortcut to view Cart.
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: inStock
                    ? () {
                        appState.cart.addToCart(product, quantity: _quantity);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Added $_quantity × ${product.name} to cart',
                            ),
                            action: SnackBarAction(
                              label: 'View Cart',
                              onPressed: () =>
                                  Navigator.pushNamed(context, AppRoutes.cart),
                            ),
                          ),
                        );
                      }
                    : null,
                icon: const Icon(Icons.shopping_cart),
                label: Text(inStock ? 'Add to Cart' : 'Out of Stock'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

