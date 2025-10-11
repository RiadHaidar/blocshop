import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:blocshop/features/products/data/models/get_product_response.dart';
import 'package:blocshop/features/products/presentation/widgets/categories_container.dart';
import 'package:blocshop/features/products/presentation/widgets/review_row.dart';
import 'package:flutter/material.dart';

class ProductInfoSection extends StatelessWidget {
  final GetProductResponse product;
  final List<String> images;
  final int selectedImageIndex;
  final ValueChanged<int> onSelectImage;

  const ProductInfoSection({
    super.key,
    required this.product,
    required this.images,
    required this.selectedImageIndex,
    required this.onSelectImage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Type',
                    style: TextStyles.font14TextGreyRegular,
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: Text(
                      product.name,
                      style: TextStyles.font17BlackMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Price',
                    style: TextStyles.font14TextGreyRegular,
                  ),
                  const SizedBox(height: 4),
                  if (product.hasDiscount) ...[
                    Text(
                      '\$${product.price.toStringAsFixed(0)}',
                      style: TextStyles.font14TextGreyRegular.copyWith(
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    Text(
                      '\$${product.finalPrice.toStringAsFixed(0)}',
                      style: TextStyles.font17BlackMedium,
                    ),
                  ] else
                    Text(
                      '\$${product.price.toStringAsFixed(0)}',
                      style: TextStyles.font17BlackMedium,
                    ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          if (images.length > 1)
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => onSelectImage(index),
                    child: Container(
                      width: 80,
                      height: 80,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: selectedImageIndex == index
                              ? ColorsManager.primary
                              : Colors.grey.shade300,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.network(
                          images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: ColorsManager.lightBackground,
                              child: const Center(
                                child: Icon(
                                  Icons.image_not_supported_outlined,
                                  color: ColorsManager.textGrey,
                                  size: 30,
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
                  );
                },
              ),
            ),

          const SizedBox(height: 24),

          Text(
            'Description',
            style: TextStyles.font17BlackMedium,
          ),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: TextStyles.font14TextGreyRegular,
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: product.isInStock
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  product.isInStock
                      ? 'In Stock (${product.stock})'
                      : 'Out of Stock',
                  style: TextStyle(
                    color: product.isInStock
                        ? Colors.green
                        : Colors.red,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (product.categories.isNotEmpty)
                CategoriesContainer(category: product.categories.first),
            ],
          ),

          const SizedBox(height: 24),

          ReviewRow(
            rating: product.rating,
            reviewsCount: product.reviewsCount,
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}


