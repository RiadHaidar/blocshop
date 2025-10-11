import 'package:blocshop/core/di/dependency_injection.dart';
import 'package:blocshop/features/login/data/repos/login_repo.dart';
import 'package:blocshop/features/login/presentation/logic/login_cubit.dart';
import 'package:blocshop/features/products/presentation/logic/products_cubit.dart';
import 'package:blocshop/features/products/presentation/screens/home_screen.dart';
import 'package:blocshop/features/products/presentation/screens/product_details_page.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_cubit.dart';
import 'package:blocshop/features/cart/presentation/screens/cart_screen.dart';
import 'package:blocshop/features/products/presentation/screens/products_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:blocshop/core/routing/routes.dart';
import 'package:blocshop/core/services/authentication_service.dart';
import 'package:blocshop/features/login/presentation/screens/login_screen.dart';
import 'package:get_it/get_it.dart';

class AppRouter {
  static GoRouter getRouter() {
    return GoRouter(
      initialLocation: Routes.login,
      debugLogDiagnostics: true,
      redirect: (BuildContext context, GoRouterState state) async {
        final authService = GetIt.instance<AuthenticationService>();
        final isAuthenticated = await authService.isAuthenticated();

        final currentPath = state.matchedLocation;

        // List of routes that require authentication
        final protectedRoutes = [Routes.home];

        // List of auth routes that authenticated users shouldn't access
        final authRoutes = [Routes.login, Routes.register];

        // If user is not authenticated and trying to access protected route
        if (!isAuthenticated && protectedRoutes.contains(currentPath)) {
          return Routes.login;
        }

        // If user is authenticated and trying to access auth routes
        if (isAuthenticated && authRoutes.contains(currentPath)) {
          return Routes.home;
        }

        return null; // No redirect needed
      },
      routes: <RouteBase>[
        GoRoute(
          path: Routes.login,
          name: Routes.login,
          pageBuilder: (context, state) => NoTransitionPage(
            child: BlocProvider(
              create: (context) => LoginCubit(GetIt.instance<LoginRepo>()),
              child: LoginScreen(),
            ),
          ),
        ),

        GoRoute(
          path: Routes.home,
          name: Routes.home,
          pageBuilder: (context, state) => NoTransitionPage(
            child: MultiBlocProvider(
              providers: [
                BlocProvider(create: (context) => ProductsCubit(getIt())),
                BlocProvider(create: (context) => CartCubit(getIt())),
              ],
              child: const ProductsScreen(),
            ),
          ),
        ),

        GoRoute(
          path: Routes.producetDetails,
          name: Routes.producetDetails,
          pageBuilder: (context, state) => NoTransitionPage(
            child: MultiBlocProvider(
              providers: [
                BlocProvider(create: (context) => ProductsCubit(getIt())),
                 BlocProvider.value(
              value: CartCubit(getIt()),)
              ],
              child: ProductDetailsPage(productId: state.extra as String),
            ),
          ),
        ),
        GoRoute(
          path: Routes.cart,
          name: Routes.cart,
          pageBuilder: (context, state) => NoTransitionPage(
            child: BlocProvider.value(
              value: CartCubit(getIt()),
              child: const CartScreen(),
            ),
          ),
        ),
      ],
    );
  }
}
