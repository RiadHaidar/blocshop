import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:blocshop/features/products/presentation/widgets/categories_bloc_builder.dart';
import 'package:blocshop/features/products/presentation/widgets/products_bloc_builder.dart';

import 'package:flutter/material.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello', style: TextStyles.font28BlackSemiBold),
                      Text(
                        'Welcome to Laza.',
                        style: TextStyles.font17TextGreyRegular,
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorsManager.lightBackground,
        
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search',
                            hintStyle: TextStyles.font17TextGreyRegular,
                            prefixIcon: Icon(Icons.search),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: ColorsManager.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.mic_outlined, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Choose Brand'),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'View All',
                      style: TextStyles.font13TextGreyRegular,
                    ),
                  ),
                ],
              ),
        
              const CategoriesBlocBuilder(),
        
              SizedBox(height: 20),
              const Expanded(child: ProductsBlocBuilder()),
        
            ],
          ),
        ),
      ),
    );
  }
}
