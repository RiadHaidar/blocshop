import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/features/cart/data/models/cart_response.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_cubit.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;

  const CartItemWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ColorsManager.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: ColorsManager.lightSecondary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.productCoverUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: ColorsManager.lightBackground,
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: ColorsManager.textGrey,
                        size: 40,
                      ),
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: ColorsManager.lightBackground,
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                        strokeWidth: 2,
                        color: ColorsManager.primary,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  item.productName,
                  style: const TextStyle(
                    color: ColorsManager.textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),

                // Brand/Category (using a generic label for now)
                const Text(
                  'Nike Sportswear',
                  style: TextStyle(
                    color: ColorsManager.textGrey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),

                // Price and Tax
                Row(
                  children: [
                    Text(
                      '\$${item.finalPricePerUnit.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: ColorsManager.textDark,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    if (item.discountPercentage > 0)
                      Text(
                        '(-\$${(item.basePricePerUnit - item.finalPricePerUnit).toStringAsFixed(2)} Tax)',
                        style: const TextStyle(
                          color: ColorsManager.textGrey,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),

                // Quantity Controls and Delete Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Quantity Controls
                    Container(
                      decoration: BoxDecoration(
                        color: ColorsManager.lightSecondary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          // Decrease Button
                          InkWell(
                            onTap: () {
                              if (item.quantity > 1) {
                                context.read<CartCubit>().deleteCartItem(item.itemId);
                                // Add back with decreased quantity
                                context.read<CartCubit>().addToCart(
                                      item.productId,
                                      item.quantity - 1,
                                    );
                              }
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                                color: ColorsManager.textDark,
                              ),
                            ),
                          ),

                          // Quantity
                          Container(
                            width: 40,
                            alignment: Alignment.center,
                            child: Text(
                              '${item.quantity}',
                              style: const TextStyle(
                                color: ColorsManager.textDark,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          // Increase Button
                          InkWell(
                            onTap: () {
                              if (item.quantity < item.productStock) {
                                context.read<CartCubit>().deleteCartItem(item.itemId);
                                // Add back with increased quantity
                                context.read<CartCubit>().addToCart(
                                      item.productId,
                                      item.quantity + 1,
                                    );
                              }
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.keyboard_arrow_up,
                                size: 20,
                                color: ColorsManager.textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Delete Button
                    InkWell(
                      onTap: () {
                        // Show confirmation dialog
                        showDialog(
                          context: context,
                          builder: (dialogContext) => AlertDialog(
                            title: const Text('Remove Item'),
                            content: const Text(
                              'Are you sure you want to remove this item from your cart?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(dialogContext),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(dialogContext);
                                  context.read<CartCubit>().deleteCartItem(item.itemId);
                                },
                                child: const Text(
                                  'Remove',
                                  style: TextStyle(color: ColorsManager.error),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: ColorsManager.lightSecondary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.delete_outline,
                          size: 20,
                          color: ColorsManager.textGrey,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
