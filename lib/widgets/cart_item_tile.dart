import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/theme.dart';
import 'package:my_flutter_app/models/cart_item_model.dart';

// Why: Displays one cart item with quantity controls, subtotal, and delete action.
// Fixes the duplicate quantity Text widget and removes the incorrect '₹' prefix
// from the quantity count.
class CartItemTile extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  const CartItemTile({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  Widget _buildThumbnail() {
    final fallback = Container(
      width: 78,
      height: 78,
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(
        Icons.shopping_bag_outlined,
        color: AppTheme.primaryColor,
        size: 32,
      ),
    );

    if (item.imageUrl.trim().isEmpty) return fallback;

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        item.imageUrl,
        width: 78,
        height: 78,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Why: Visual thumbnail makes it easy to identify each product in the cart.
            _buildThumbnail(),
            const SizedBox(width: 12),

            // Why: Expanded keeps product text and quantity controls responsive on narrow screens.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.productName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${item.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Why: Quantity stepper lets users adjust units without leaving the cart.
                  Row(
                    children: [
                      IconButton(
                        onPressed: onDecrease,
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(Icons.remove_circle_outline),
                        color: AppTheme.primaryColor,
                      ),
                      Text(
                        '${item.quantity}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      IconButton(
                        onPressed: onIncrease,
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(Icons.add_circle_outline),
                        color: AppTheme.primaryColor,
                      ),
                    ],
                  ),
                  Text(
                    'Subtotal: ₹${item.subtotal.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),

            // Why: One-tap remove button clears the item directly from the cart.
            IconButton(
              onPressed: onRemove,
              tooltip: 'Remove item',
              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
