# BlocShop

A Flutter e-commerce application demonstrating best practices for state management with BLoC, dependency injection, and API integration.

## Project Overview

BlocShop is a minimal e-commerce application built to showcase:
- **Cross-communication between Cubits** - How different feature Cubits can interact properly
- **Proper Dependency Injection** - Right way to initialize and manage dependencies with GetIt
- **BLoC State Management** - Correct utilization of BLoC pattern with proper scope management
- **Networking Setup** - Centralized API client with comprehensive error handling
- **BlocProvider.value Usage** - Reusing existing Cubit instances across the widget tree

> **Note**: This is a demonstration app focused on architecture patterns rather than full clean architecture implementation. The goal is to show correct DI and BLoC usage patterns in a practical, understandable way.

## Architecture

### Feature-Based Structure

```
lib/
├── core/
│   ├── di/
│   │   └── dependency_injection.dart        # GetIt DI container setup
│   ├── networking/
│   │   ├── api_constants.dart               # API endpoints
│   │   ├── dio_factory.dart                 # Dio HTTP client configuration
│   │   ├── api_error_handler.dart           # Centralized error handling
│   │   ├── api_error_model.dart             # Error data models
│   │   └── api_result.dart                  # Result wrapper (Success/Failure)
│   ├── routing/
│   │   ├── routes.dart                      # Route constants
│   │   └── app_router.dart                  # GoRouter configuration
│   ├── theming/
│   │   ├── colors.dart                      # App color palette
│   │   └── styles.dart                      # Text styles
│   ├── helpers/
│   │   └── shared_pref_helper.dart          # Local storage utilities
│   └── services/
│       └── authentication_service.dart      # Auth state management
│
├── features/
│   ├── login/
│   │   ├── data/
│   │   │   ├── models/                      # Login request/response models
│   │   │   ├── apis/                        # Login API service (Retrofit)
│   │   │   └── repos/                       # Login repository
│   │   └── presentation/
│   │       ├── logic/                       # LoginCubit + States
│   │       └── screens/                     # Login UI
│   │
│   ├── products/
│   │   ├── data/
│   │   │   ├── models/                      # Product models
│   │   │   ├── apis/                        # Products API service
│   │   │   └── repos/                       # Products repository
│   │   └── presentation/
│   │       ├── logic/                       # ProductsCubit + States
│   │       ├── screens/                     # Products list, details screens
│   │       └── widgets/                     # Reusable product widgets
│   │
│   └── cart/
│       ├── data/
│       │   ├── models/                      # Cart models
│       │   ├── apis/                        # Cart API service
│       │   └── repos/                       # Cart repository
│       └── presentation/
│           ├── logic/                       # CartCubit + States
│           ├── screens/                     # Cart screen
│           └── widgets/                     # Cart item widgets
│
├── home_screen.dart                         # Bottom navigation wrapper
└── blocshop.dart                            # App entry point
```

## Dependency Injection Setup

### GetIt Container (`dependency_injection.dart`)

The DI container is set up with a hierarchical dependency structure:

```dart
final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Core Services (Singleton)
  getIt.registerLazySingleton<Dio>(() => DioFactory.getDio());

  // API Services (Singleton - reuses Dio instance)
  getIt.registerLazySingleton<LoginApiService>(() => LoginApiService(getIt()));
  getIt.registerLazySingleton<ProductsApiService>(() => ProductsApiService(getIt()));
  getIt.registerLazySingleton<CartApiService>(() => CartApiService(getIt()));

  // Repositories (Factory - new instance each time)
  getIt.registerFactory<LoginRepo>(() => LoginRepo(getIt()));
  getIt.registerFactory<ProductsRepo>(() => ProductsRepo(getIt()));
  getIt.registerFactory<CartRepo>(() => CartRepo(getIt()));
}
```

**Dependency Chain:**
```
Cubit → Repository → API Service → Dio Client
```

## Routing Architecture with BLoC Integration

### GoRouter Configuration

The app uses GoRouter with strategic BLoC provider placement based on the widget hierarchy and scope requirements.

#### Route Structure

```dart
GoRouter(
  routes: [
    // Auth Routes - Independent BLoC instances
    GoRoute(
      path: '/login',
      pageBuilder: (_) => BlocProvider(
        create: (_) => LoginCubit(getIt()),
        child: LoginScreen(),
      ),
    ),

    // Home Route - Root-level BLoC instances
    GoRoute(
      path: '/home',
      pageBuilder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ProductsCubit(getIt())),
          BlocProvider(create: (_) => CartCubit(getIt())),
        ],
        child: HomeScreen(), // Bottom nav wrapper
      ),
    ),

    // Product Details - Uses existing BLoC instances
    GoRoute(
      path: '/productDetails',
      pageBuilder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ProductsCubit(getIt())),
          BlocProvider.value(value: CartCubit(getIt())),
        ],
        child: ProductDetailsPage(),
      ),
    ),

    // Cart Route - Reuses existing instance
    GoRoute(
      path: '/cart',
      pageBuilder: (_) => BlocProvider.value(
        value: CartCubit(getIt()),
        child: CartScreen(),
      ),
    ),
  ],
)
```

### BLoC Scope Strategy

#### 1. **HomeScreen - Root Level Providers**

```dart
MultiBlocProvider(
  providers: [
    BlocProvider(create: (_) => ProductsCubit(getIt())),
    BlocProvider(create: (_) => CartCubit(getIt())),
  ],
  child: HomeScreen(), // Contains bottom nav
)
```

**Rationale:**
- HomeScreen wraps all main app screens (Products, Cart, Favorites, Wallet)
- It's the first screen after authentication, making it the ideal place for root-level state
- ProductsCubit and CartCubit are needed across multiple child screens
- This follows the BLoC scope principle: "Provide BLoCs as close to their usage point as possible, but high enough to be accessible by all consumers"

#### 2. **BlocProvider.value - Reusing Instances**

Used for accessing already-initialized Cubit instances from parent routes:

```dart
BlocProvider.value(
  value: CartCubit(getIt()), // Accesses existing instance
  child: CartScreen(),
)
```

**Why BlocProvider.value?**
- **Prevents duplicate instances**: We don't want multiple CartCubit instances managing different cart states
- **Preserves state**: Cart data remains consistent across navigation
- **Proper lifecycle**: The original instance created at HomeScreen manages the lifecycle
- **Follows BLoC best practices**: One source of truth for cart state

**Hierarchy Explanation:**
```
HomeScreen (ProductsCubit + CartCubit created)
  └── Bottom Navigation
      ├── Tab 0: ProductsScreen (access via context.read<ProductsCubit>())
      ├── Tab 1: CartScreen (access via context.read<CartCubit>())
      ├── Tab 2: Favorites (Placeholder)
      └── Tab 3: Wallet (Placeholder)

ProductDetailsPage (navigated from ProductsScreen)
  └── Uses CartCubit.value to access existing cart instance
      (Since it needs to add items to the same cart)
```

### Cross-Cubit Communication Example

**Scenario**: Adding a product to cart from ProductDetailsPage

```dart
// In ProductDetailsPage
onPressed: (quantity) {
  // CartCubit is accessible via context since it was provided at HomeScreen
  context.read<CartCubit>().addToCart(productId, quantity);

  // Shows snackbar on success via BlocListener
}

// CartCubit internally
Future<void> addToCart(String productId, int quantity) async {
  emit(AddToCartLoading());
  final result = await _repo.addToCart(request);
  result.when(
    success: (data) {
      emit(AddToCartSuccess(data));
      getCart(); // Automatically refreshes cart
    },
    failure: (error) => emit(AddToCartFailure(error)),
  );
}
```

## Networking Layer

### Centralized API Configuration

#### DioFactory (`dio_factory.dart`)
```dart
class DioFactory {
  static Dio getDio() {
    Dio dio = Dio();

    // Base configuration
    dio.options.connectTimeout = Duration(seconds: 30);
    dio.options.receiveTimeout = Duration(seconds: 30);

    // Authentication interceptor
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await SharedPrefHelper.getString('token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));

    // Logging interceptor
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));

    return dio;
  }
}
```

### Error Handling Pattern

#### ApiResult Wrapper
```dart
@Freezed()
abstract class ApiResult<T> with _$ApiResult<T> {
  const factory ApiResult.success(T data) = Success<T>;
  const factory ApiResult.failure(String error) = Failure<T>;
}
```

**Usage in Repository:**
```dart
Future<ApiResult<ProductsResponse>> getProducts() async {
  try {
    final result = await _apiService.getProducts();
    return ApiResult.success(result);
  } catch (e) {
    return ApiResult.failure(ErrorHandler.handle(e).message);
  }
}
```

**Usage in Cubit:**
```dart
void getProducts() async {
  emit(ProductsLoading());
  final result = await _repo.getProducts();
  result.when(
    success: (data) => emit(ProductsSuccess(data)),
    failure: (error) => emit(ProductsFailure(error)),
  );
}
```

## Key Design Decisions

### 1. Why Not Full Clean Architecture?
This is a demonstration app focusing on:
- Proper state management patterns
- Correct DI setup and usage
- Cross-feature communication
- Network layer architecture

Full clean architecture would add unnecessary complexity for a learning-focused project.

### 2. Why Feature-Based Structure?
- **Scalability**: Easy to add new features
- **Maintainability**: Related code is grouped together
- **Clear boundaries**: Each feature is self-contained
- **Team collaboration**: Multiple developers can work on different features

### 3. Why GetIt for DI?
- **Type-safe**: Compile-time dependency resolution
- **Flexible**: Supports singleton, factory, and lazy singleton patterns
- **Minimal boilerplate**: Simple API compared to alternatives
- **Performance**: Efficient instance management

### 4. Why GoRouter?
- **Declarative routing**: Clear route definitions
- **Type-safe navigation**: Compile-time route checking
- **Deep linking support**: Out-of-the-box URL handling
- **Nested navigation**: Supports complex navigation patterns

## State Management Patterns

### BLoC State Organization
```dart
// Sealed class for exhaustive state matching
sealed class ProductsStates {}

// Initial state
final class ProductsInitial extends ProductsStates {}

// Loading states (can have multiple per action)
final class ProductsLoading extends ProductsStates {}
final class ProductDetailLoading extends ProductsStates {}

// Success states with data
final class ProductsSuccess extends ProductsStates {
  final ProductsResponse response;
  ProductsSuccess(this.response);
}

// Failure states with error messages
final class ProductsFailure extends ProductsStates {
  final String message;
  ProductsFailure(this.message);
}
```

### BLoC Event Handling Pattern
```dart
class ProductsCubit extends Cubit<ProductsStates> {
  final ProductsRepo _repo;

  ProductsCubit(this._repo) : super(ProductsInitial());

  // Public methods represent user actions/events
  void getProducts() async {
    emit(ProductsLoading());
    final result = await _repo.getProducts();
    result.when(
      success: (data) => emit(ProductsSuccess(data)),
      failure: (error) => emit(ProductsFailure(error)),
    );
  }

  void getProductById(String id) async {
    emit(ProductDetailLoading());
    final result = await _repo.getProductById(id);
    result.when(
      success: (data) => emit(ProductDetailSuccess(data)),
      failure: (error) => emit(ProductDetailFailure(error)),
    );
  }
}
```

## Getting Started

### Prerequisites
- Flutter SDK: >=3.0.0
- Dart SDK: >=3.0.0

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd blocshop
```

2. Install dependencies
```bash
flutter pub get
```

3. Run code generation (for Freezed, Retrofit, Json Serializable)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app
```bash
flutter run
```

## Key Packages Used

- **flutter_bloc**: ^8.1.3 - State management
- **get_it**: ^7.6.0 - Dependency injection
- **dio**: ^5.3.3 - HTTP client
- **retrofit**: ^4.0.3 - Type-safe API client
- **go_router**: ^12.0.0 - Declarative routing
- **freezed**: ^2.4.5 - Code generation for unions/patterns
- **json_serializable**: ^6.7.1 - JSON serialization

## Project Highlights

### 1. Cross-Cubit Communication
ProductDetailsPage can interact with CartCubit because both are in the same BLoC scope (provided at HomeScreen).

### 2. Proper BLoC Lifecycle
- Created when needed (at route level)
- Disposed automatically when route is popped
- Reused via `.value` when appropriate

### 3. Type-Safe API Layer
Retrofit generates type-safe API clients from interface definitions, catching errors at compile time.

### 4. Centralized Error Handling
All network errors flow through a single handler, ensuring consistent error messages and logging.

### 5. Clean Separation of Concerns
- **Presentation**: UI + BLoC (logic)
- **Data**: API + Repository (data sources)
- **Core**: Shared utilities and configuration

## Learning Resources

This project demonstrates:
- ✅ BLoC state management best practices
- ✅ Dependency injection patterns
- ✅ Repository pattern implementation
- ✅ Error handling strategies
- ✅ API integration with Retrofit
- ✅ Navigation with GoRouter
- ✅ Feature-based architecture
- ✅ BLoC scope management

## License

This project is created for educational purposes.
