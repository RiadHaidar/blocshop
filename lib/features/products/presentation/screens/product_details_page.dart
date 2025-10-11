import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_cubit.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_states.dart';
import 'package:blocshop/features/products/data/models/get_product_response.dart';
import 'package:blocshop/features/products/presentation/logic/products_cubit.dart';
import 'package:blocshop/features/products/presentation/logic/products_states.dart';
import 'package:blocshop/features/products/presentation/widgets/add_to_cart_button.dart';
import 'package:blocshop/features/products/presentation/widgets/categories_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:blocshop/features/products/presentation/widgets/review_row.dart';
import 'package:blocshop/features/products/presentation/widgets/product_info_section.dart';

class ProductDetailsPage extends StatefulWidget {
  final String productId;
  const ProductDetailsPage({super.key, required this.productId});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int _selectedImageIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<ProductsCubit>().getProductById(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: MultiBlocListener(
        listeners: [
          BlocListener<ProductsCubit, ProductsStates>(
            listener: (context, state) {
              if (state is ProductDetailFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
          BlocListener<CartCubit, CartStates>(
            listener: (context, state) {
              if (state is AddToCartSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: const [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 8),
                        Text('Item added to cart successfully!'),
                      ],
                    ),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
              } else if (state is AddToCartFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        const Icon(Icons.error_outline, color: Colors.white),
                        const SizedBox(width: 8),
                        Expanded(child: Text(state.message)),
                      ],
                    ),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 3),
                  ),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<ProductsCubit, ProductsStates>(
 buildWhen: (previous, current) => current is 
         ProductDetailLoading || current is ProductDetailSuccess || 
         current is ProductDetailFailure ,

          builder: (context, state) {
          if (state is ProductDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProductDetailSuccess) {
            final product = state.response;
            final images = [
              product.coverPictureUrl,
              ...?product.productPictures
            ];

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top image section with back and cart buttons
                        Stack(
                          children: [
                            Container(
                              height: 400,
                              width: double.infinity,
                              color: const Color(0xFFF5F5F5),
                              child: Image.network(
                                images[_selectedImageIndex],
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: ColorsManager.lightBackground,
                                    child: const Center(
                                      child: Icon(
                                        Icons.image_not_supported_outlined,
                                        color: ColorsManager.textGrey,
                                        size: 100,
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
                                        color: ColorsManager.primary,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Back and Cart buttons
                            Positioned(
                              top: 50,
                              left: 16,
                              right: 16,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.1),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: IconButton(
                                      icon: const Icon(Icons.arrow_back),
                                      onPressed: () => context.pop(),
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.1),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: IconButton(
                                      icon: const Icon(Icons.shopping_bag_outlined),
                                      onPressed: () {
                                        // TODO: Navigate to cart
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Discount badge
                            if (product.hasDiscount)
                              Positioned(
                                top: 50,
                                right: 80,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '-${product.discountPercentage}%',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),

                        // Product info section
                     ProductInfoSection(
  product: product,
  images: images,
  selectedImageIndex: _selectedImageIndex,
  onSelectImage: (index) {
    setState(() {
      _selectedImageIndex = index;
    });
  },
)
                      ],
                    ),
                  ),
                ),

                // Add to Cart button at bottom
                AddToCartButtonSection(product: product,
                
                onPressed: (quantity) {
                  context.read<CartCubit>().addToCart(widget.productId , quantity);
                },),
            
              ],
            );
          }

          if (state is ProductDetailFailure) {
            return _ErrorHandler(
              message: state.message,
              onRetry: () => context.read<ProductsCubit>().getProductById(widget.productId),
            );
          }

          return const SizedBox();
        },
      ),
      ),
    );
  }
}

class _ErrorHandler extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorHandler({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 60, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Failed to load product',
            style: TextStyles.font17BlackMedium,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyles.font14TextGreyRegular,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
