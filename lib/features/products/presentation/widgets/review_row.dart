import 'package:blocshop/core/theming/styles.dart';
import 'package:flutter/material.dart';

class ReviewRow extends StatelessWidget {
  final double rating;
  final int reviewsCount;

  const ReviewRow({super.key, required this.rating, required this.reviewsCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Reviews',
          style: TextStyles.font17BlackMedium,
        ),
        Row(
          children: [
            const Icon(
              Icons.star,
              color: Colors.amber,
              size: 20,
            ),
            const SizedBox(width: 4),
            Text(
              '$rating',
              style: TextStyles.font14TextGreyRegular,
            ),
            const SizedBox(width: 4),
            Text(
              '($reviewsCount reviews)',
              style: TextStyles.font14TextGreyRegular,
            ),
          ],
        ),
      ],
    );
  }
}


