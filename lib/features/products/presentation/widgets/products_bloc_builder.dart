import 'package:blocshop/core/routing/routes.dart';
import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/features/products/presentation/logic/products_cubit.dart';
import 'package:blocshop/features/products/presentation/logic/products_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductsBlocBuilder extends StatelessWidget {
  const ProductsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsStates>(
      buildWhen: (previous, current) =>
          current is ProductsLoading ||
          current is ProductsSuccess ||
          current is ProductsFailure,
      builder: (context, state) {
        if (state is ProductsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ProductsSuccess) {
          final products = state.response.items;
          return GridView.builder(
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.6,
              mainAxisSpacing: 0,
              crossAxisSpacing: 10,
              crossAxisCount: 2,
            ),
            itemBuilder: (context, index) => GestureDetector(
              onTap: () {
                context.pushNamed(
                  Routes.producetDetails,
                  extra: products[index].id,
                );
              },
              child: Column(
                children: [
                  Container(
                    height: 250,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: ColorsManager.darkSecondary,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        products[index].coverPictureUrl,
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: ColorsManager.lightBackground,
                            child: const Center(
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                color: ColorsManager.textGrey,
                                size: 60,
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
                  Text(products[index].name),
                ],
              ),
            ),
          );
        }

        if (state is ProductsFailure) {
          return const SizedBox();
        }

        return const SizedBox();
      },
    );
  }
}


