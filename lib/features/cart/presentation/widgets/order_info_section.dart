import 'package:flutter/material.dart';
import 'package:blocshop/core/theming/colors.dart';

class OrderInfoSection extends StatelessWidget {
  final double subtotal;
  final double shippingCost;
  final double total;

  const OrderInfoSection({
    super.key,
    required this.subtotal,
    required this.shippingCost,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          const Text(
            'Order Info',
            style: TextStyle(
              color: ColorsManager.textDark,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),

          // Subtotal
          _buildOrderInfoRow(
            label: 'Subtotal',
            value: '\$${subtotal.toStringAsFixed(0)}',
            isTotal: false,
          ),
          const SizedBox(height: 12),

          // Shipping Cost
          _buildOrderInfoRow(
            label: 'Shipping cost',
            value: '\$${shippingCost.toStringAsFixed(0)}',
            isTotal: false,
          ),
          const SizedBox(height: 12),

          // Divider
          Divider(
            color: ColorsManager.textGrey.withValues(alpha: 0.2),
            thickness: 1,
          ),
          const SizedBox(height: 12),

          // Total
          _buildOrderInfoRow(
            label: 'Total',
            value: '\$${total.toStringAsFixed(0)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfoRow({
    required String label,
    required String value,
    required bool isTotal,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isTotal ? ColorsManager.textDark : ColorsManager.textGrey,
            fontSize: isTotal ? 15 : 14,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: ColorsManager.textDark,
            fontSize: isTotal ? 16 : 15,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
