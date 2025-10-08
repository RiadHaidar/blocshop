# BlocShop - Core Architecture Documentation

## Overview
This document describes the core infrastructure setup for the BlocShop Flutter application, following clean architecture principles.

---

## Project Structure

```
lib/
├── core/
│   ├── di/
│   │   └── dependency_injection.dart       # GetIt service locator setup
│   ├── networking/
│   │   ├── api_constants.dart              # API endpoints and configuration
│   │   ├── api_error_handler.dart          # Centralized error handling
│   │   ├── api_error_model.dart            # Error model with json serialization
│   │   ├── api_result.dart                 # Result wrapper using Freezed
│   │   ├── dio_factory.dart                # Dio HTTP client factory
│   │   └── network_info.dart               # Network connectivity checker
│   ├── routing/
│   │   ├── app_router.dart                 # GoRouter configuration
│   │   └── routes.dart                     # Route constants
│   ├── helpers/
│   │   ├── constants.dart                  # App-wide constants (SharedPref keys)
│   │   └── shared_pref_helper.dart         # SharedPreferences utility
│   └── services/
│       └── authentication_service.dart      # Token management service
└── main.dart                                # App entry point
```

---

## Core Components

### 1. Dependency Injection (`core/di/`)

**File:** `dependency_injection.dart`

Uses **GetIt** as a service locator pattern for dependency management.

**Currently Registered Services:**
- `AuthenticationService` - Token management (singleton)
- `Dio` - HTTP client instance (singleton)
- `INetworkInfo` - Network connectivity checker (singleton)

**Usage:**
```dart
// In main.dart
await setupGetIt();

// Accessing services
final authService = getIt<AuthenticationService>();
final dio = getIt<Dio>();
```

---

### 2. Networking Layer (`core/networking/`)

#### **DioFactory**
Creates and configures Dio HTTP client with:
- Base URL configuration
- Timeout settings
- Authorization interceptor (auto-adds Bearer token)
- 401 handling (auto-logout on unauthorized)
- Request/response logging

#### **API Error Handling**
- `ApiErrorModel` - Structured error response
- `ApiErrorHandler` - Converts Dio exceptions to readable errors
- `ApiResult<T>` - Freezed union type for Success/Failure results

#### **Network Info**
- Checks device connectivity status
- Provides connectivity change stream
- Uses `connectivity_plus` package

**Configuration:**
Update `api_constants.dart` with your API base URL:
```dart
static const String baseUrl = 'https://your-api.com';
```

---

### 3. Routing (`core/routing/`)

**GoRouter Configuration:**
- Declarative routing with path-based navigation
- Auth-based redirects (protected routes)
- Splash screen handling
- No-transition page animations

**Current Routes:**
- `/` - Splash (auto-redirects based on auth)
- `/login` - Login screen (placeholder)
- `/register` - Register screen (placeholder)
- `/home` - Home screen (requires auth, placeholder)

**Redirect Logic:**
- Unauthenticated users → Login
- Authenticated users on auth screens → Home
- Protected routes require authentication

**Adding New Routes:**
1. Add constant to `routes.dart`
2. Add GoRoute in `app_router.dart`
3. Update redirect logic if needed

---

### 4. Authentication Service (`core/services/`)

**Responsibilities:**
- Token storage in SharedPreferences
- Token validation (48-hour expiry)
- Auth state management

**Key Methods:**
```dart
await authService.setToken(token);           // Save token
bool isAuth = await authService.isAuthenticated(); // Check auth
String? token = await authService.getAuthToken();  // Get valid token
await authService.clearAuthToken();          // Logout
```

---

### 5. Helpers (`core/helpers/`)

#### **SharedPrefHelper**
Wrapper around SharedPreferences with type-safe methods:
```dart
await SharedPrefHelper.setData('key', 'value');
String? value = SharedPrefHelper.getString('key');
bool exists = SharedPrefHelper.containsKey('key');
await SharedPrefHelper.clearAll();
```

#### **Constants**
Centralized storage keys:
```dart
SharedPrefKeys.userToken
SharedPrefKeys.userId
SharedPrefKeys.themeMode
```

---

## Dependencies

### Core Dependencies
- `flutter_bloc: ^8.1.6` - State management
- `get_it: ^8.0.2` - Service locator
- `dio: ^5.7.0` - HTTP client
- `go_router: ^14.6.2` - Declarative routing
- `shared_preferences: ^2.3.3` - Local storage
- `connectivity_plus: ^6.1.1` - Network status

### Code Generation
- `freezed: ^2.5.7` - Union types & immutability
- `json_serializable: ^6.8.0` - JSON serialization
- `build_runner: ^2.4.13` - Code generation runner

---

## Getting Started

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Generate Code
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Update API Configuration
Edit `lib/core/networking/api_constants.dart`:
```dart
static const String baseUrl = 'https://your-api.com';
```

### 4. Run the App
```bash
flutter run
```

---

## Next Steps

### Feature Development
1. Create `features/` folder for business logic
2. Implement feature-specific:
   - Data layer (APIs, models, repositories)
   - Domain layer (use cases, entities)
   - Presentation layer (screens, widgets, cubits)

### Example Feature Structure
```
features/
└── products/
    ├── data/
    │   ├── models/
    │   ├── apis/
    │   └── repos/
    ├── domain/
    │   ├── entities/
    │   └── use_cases/
    └── presentation/
        ├── screens/
        ├── widgets/
        └── logic/
```

### Repository Pattern
```dart
// Register in dependency_injection.dart
getIt.registerLazySingleton<ProductApiService>(
  () => ProductApiService(getIt<Dio>())
);
getIt.registerLazySingleton<ProductRepository>(
  () => ProductRepository(getIt<ProductApiService>())
);
```

---

## Architecture Principles

1. **Separation of Concerns** - Each layer has a single responsibility
2. **Dependency Inversion** - High-level modules don't depend on low-level modules
3. **Clean Architecture** - Business logic is independent of frameworks
4. **Testability** - Easy to mock dependencies for testing
5. **Scalability** - Easy to add new features without touching core

---

## Notes

- All placeholder screens in `app_router.dart` should be replaced with actual screen implementations
- Network layer is ready for API integration
- Authentication flow is implemented but needs UI screens
- Error handling is centralized and ready to use
- Code generation files (.g.dart, .freezed.dart) are auto-generated

---

## Code Generation Commands

```bash
# Watch mode (auto-regenerate on file changes)
dart run build_runner watch --delete-conflicting-outputs

# One-time build
dart run build_runner build --delete-conflicting-outputs

# Clean and rebuild
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

---

## Questions & Troubleshooting

### Build runner conflicts?
```bash
dart run build_runner clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### Import errors?
- Make sure `flutter pub get` completed successfully
- Check that package name in imports matches `pubspec.yaml` (blocshop)
- Restart IDE/analyzer

### Routes not working?
- Check route paths match exactly (case-sensitive)
- Verify redirect logic in `app_router.dart`
- Check authentication state

---

**Created:** 2025-10-08
**Based on:** iitjobs reference architecture
**Status:** Core infrastructure complete, ready for feature development
