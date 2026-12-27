import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/models/product_model.dart';

// Why: Reusable product grid card shared by Home and Categories screens.
// Removed unnecessary 'dart:ui' import and added tap handling, stock badge,
// and offline-safe placeholder visuals.
class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onAddToCart;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
    this.onTap,
  });

  // Why: Picks a matching fashion/beauty icon when no network image is available.
  IconData _placeholderIcon() {
    switch (product.categoryId) {
      case 'CAT01':
        return Icons.checkroom;
      case 'CAT02':
        return Icons.woman;
      case 'CAT03':
        return Icons.ice_skating;
      case 'CAT04':
        return Icons.diamond_outlined;
      case 'CAT05':
        return Icons.shopping_bag_outlined;
      case 'CAT06':
        return Icons.brush_outlined;
      default:
        return Icons.shopping_bag;
    }
  }

  Widget _buildImageArea() {
    final placeholder = Container(
      width: double.infinity,
      color: AppTheme.backgroundColor,
      child: Icon(
        _placeholderIcon(),
        size: 52,
        color: AppTheme.primaryColor.withValues(alpha: 0.75),
      ),
    );

    if (product.imageUrl.trim().isEmpty) {
      return placeholder;
    }

    return Image.network(
      product.imageUrl,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }

  @override
  Widget build(BuildContext context) {
    final inStock = product.stock > 0;

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Why: Displays product image with an out-of-stock pill overlay when needed.
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildImageArea(),
                  if (!inStock)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade600,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Out of Stock',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Why: Compact product metadata and Add to Cart action keep grid rows aligned.
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${product.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: inStock ? onAddToCart : null,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        textStyle: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: Text(inStock ? 'Add to Cart' : 'Unavailable'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
