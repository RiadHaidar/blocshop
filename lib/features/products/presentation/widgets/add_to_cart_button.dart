import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:blocshop/features/products/data/models/get_product_response.dart';
import 'package:flutter/material.dart';

class AddToCartButtonSection extends StatefulWidget {
  final GetProductResponse product;
  final void Function(int quantity)? onPressed;

  const AddToCartButtonSection({
    super.key,
    required this.product,
    required this.onPressed,
  });

  @override
  State<AddToCartButtonSection> createState() => _AddToCartButtonSectionState();
}

class _AddToCartButtonSectionState extends State<AddToCartButtonSection> {
  int _quantity = 1;

  void _incrementQuantity() {
    if (_quantity < widget.product.stock) {
      setState(() {
        _quantity++;
      });
    }
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Calculate total price based on quantity
    final totalPrice = widget.product.finalPrice * _quantity;
    final totalSaved = widget.product.savedAmount * _quantity;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Quantity selector
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quantity',
                  style: TextStyles.font17BlackMedium,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: ColorsManager.lightSecondary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      // Decrease Button
                      InkWell(
                        onTap: _decrementQuantity,
                        child: Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.remove,
                            size: 20,
                            color: ColorsManager.textDark,
                          ),
                        ),
                      ),
                      // Quantity
                      Container(
                        width: 50,
                        alignment: Alignment.center,
                        child: Text(
                          '$_quantity',
                          style: const TextStyle(
                            color: ColorsManager.textDark,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      // Increase Button
                      InkWell(
                        onTap: _incrementQuantity,
                        child: Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.add,
                            size: 20,
                            color: ColorsManager.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Price section
          if (widget.product.hasDiscount)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Price',
                    style: TextStyles.font17BlackMedium,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${totalPrice.toStringAsFixed(0)}',
                        style: TextStyles.font17BlackMedium.copyWith(
                          fontSize: 24,
                        ),
                      ),
                      if (totalSaved > 0)
                        Text(
                          'Saved \$${totalSaved.toStringAsFixed(0)}',
                          style: TextStyles.font14TextGreyRegular.copyWith(
                            color: Colors.green,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

          // Add to Cart button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: widget.product.isInStock
                  ? () => widget.onPressed?.call(_quantity)
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.primary,
                disabledBackgroundColor: Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                widget.product.isInStock ? 'Add to Cart' : 'Out of Stock',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
