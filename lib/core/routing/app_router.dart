import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:blocshop/core/routing/routes.dart';
import 'package:blocshop/core/services/authentication_service.dart';
import 'package:get_it/get_it.dart';

class AppRouter {
  static GoRouter getRouter() {
    return GoRouter(
      initialLocation: Routes.splash,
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

        // Handle splash screen redirect
        if (currentPath == Routes.splash) {
          return isAuthenticated ? Routes.home : Routes.login;
        }

        return null; // No redirect needed
      },
      routes: <RouteBase>[
        GoRoute(
          path: Routes.splash,
          name: Routes.splash,
          pageBuilder: (context, state) => NoTransitionPage(
            child: Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),
        ),
        GoRoute(
          path: Routes.login,
          name: Routes.login,
          pageBuilder: (context, state) => NoTransitionPage(
            child: Scaffold(
              appBar: AppBar(title: Text('Login')),
              body: Center(child: Text('Login Screen - To be implemented')),
            ),
          ),
        ),
        GoRoute(
          path: Routes.register,
          name: Routes.register,
          pageBuilder: (context, state) => NoTransitionPage(
            child: Scaffold(
              appBar: AppBar(title: Text('Register')),
              body: Center(child: Text('Register Screen - To be implemented')),
            ),
          ),
        ),
        GoRoute(
          path: Routes.home,
          name: Routes.home,
          pageBuilder: (context, state) => NoTransitionPage(
            child: Scaffold(
              appBar: AppBar(title: Text('Home')),
              body: Center(child: Text('Home Screen - To be implemented')),
            ),
          ),
        ),
      ],
    );
  }
}
