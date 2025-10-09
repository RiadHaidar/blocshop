import 'package:flutter/material.dart';
import 'package:blocshop/blocshop.dart';
import 'package:blocshop/core/di/dependency_injection.dart';
import 'package:blocshop/core/helpers/shared_pref_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  await SharedPrefHelper.init();

  // Setup Dependency Injection
  await setupGetIt();

  runApp(const BlocShopApp());
}
