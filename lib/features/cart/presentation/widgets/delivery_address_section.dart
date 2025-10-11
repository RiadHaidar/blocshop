import 'package:flutter/material.dart';
import 'package:blocshop/core/theming/colors.dart';

class DeliveryAddressSection extends StatelessWidget {
  const DeliveryAddressSection({super.key});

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Delivery Address',
                style: TextStyle(
                  color: ColorsManager.textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: ColorsManager.textGrey.withValues(alpha: 0.6),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Address Card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: ColorsManager.lightSecondary,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: ColorsManager.success.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Location Icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: ColorsManager.secondary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: ColorsManager.secondary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),

                // Address Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Chhatak, Sunamgonj 12/8AB',
                        style: TextStyle(
                          color: ColorsManager.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Sylhet',
                        style: TextStyle(
                          color: ColorsManager.textGrey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                // Checkmark
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: ColorsManager.success,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
