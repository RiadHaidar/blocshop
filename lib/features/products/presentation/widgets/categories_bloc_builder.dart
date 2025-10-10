import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:blocshop/features/products/presentation/logic/products_cubit.dart';
import 'package:blocshop/features/products/presentation/logic/products_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesBlocBuilder extends StatelessWidget {
  const CategoriesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: BlocBuilder<ProductsCubit, ProductsStates>(
        buildWhen: (previous, current) =>
            current is CategoriesLoading ||
            current is CategoriesSuccess ||
            current is CategoriesFailure,
        builder: (context, state) {
          if (state is CategoriesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CategoriesSuccess) {
            final categories = state.response;
            return ListView.builder(
              itemCount: categories.categories.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(8),
                  height: 70,
                  decoration: BoxDecoration(
                    color: ColorsManager.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    categories.categories[index].name,
                    style: TextStyles.font12WhiteMedium,
                  ),
                ),
              ),
            );
          }

          if (state is CategoriesFailure) {
            return Center(
              child: Text('Error loading categories ${state.message}'),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}


