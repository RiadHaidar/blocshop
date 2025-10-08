import 'package:flutter/material.dart';
import 'package:blocshop/core/di/dependency_injection.dart';
import 'package:blocshop/core/helpers/shared_pref_helper.dart';
import 'package:blocshop/core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  await SharedPrefHelper.init();

  // Setup Dependency Injection
  await setupGetIt();

  runApp(const BlocShopApp());
}

class BlocShopApp extends StatelessWidget {
  const BlocShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BlocShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: AppRouter.getRouter(),
    );
  }
}
