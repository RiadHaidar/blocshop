import 'package:flutter/material.dart';
import 'package:blocshop/core/routing/app_router.dart';
import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';

class BlocShopApp extends StatelessWidget {
  const BlocShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BlocShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: ColorsManager.primary),
        useMaterial3: true,
        fontFamily: TextStyles.fontFamily,
        scaffoldBackgroundColor: ColorsManager.white,
      ),
      routerConfig: AppRouter.getRouter(),
    );
  }
}
