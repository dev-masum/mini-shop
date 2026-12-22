# Mini Shop

A Flutter shopping app built with **Feature-First Clean Architecture**, **`flutter_bloc`**, **`go_router`**, **`get_it` + `injectable`**, **`retrofit`**, and **`freezed`**, powered by the public [DummyJSON Products API](https://dummyjson.com/docs/products).

---

## Environment

- **Flutter:** `3.50.3` (`stable`)
- **Dart:** `3.14.3`
- **FVM:** Pinned via `.fvmrc` *(optional—standard `flutter` commands work directly)*

---

## How to Run

All generated files (`*.freezed.dart`, `*.g.dart`, `injection.config.dart`) are committed so the project runs with **zero extra setup**:

```bash
flutter pub get
flutter run
```

*(If using FVM: `fvm flutter pub get && fvm flutter run`.)*

### Verification Commands

```bash
fvm flutter analyze --no-fatal-infos
fvm flutter test
fvm flutter build apk --release
```

---

## Features Implemented

- **Paginated Product Grid:** 2-column grid loading 10 products at a time with infinite scroll and pull-to-refresh.
- **Debounced Search:** 400 ms debounced search (`stream_transform` + `restartable()`) calling `/products/search?q={text}`.
- **Category Filter:** Horizontal category chips loaded from `/products/categories` plus an `"All"` chip.
- **Product Details:** Swipeable image gallery (`PageView` + animated dots), Hero transition from grid, brand, rating, stock badge, description, discounted price, and struck-through original price.
- **Persistent Cart:** Add to cart, `+` / `−` quantity steppers (stock-capped), remove item, line totals, grand total, AppBar item count badge, and `SharedPreferences` persistence across app restarts.
- **Checkout Summary & Order Success:** Subtotal, fixed `$5.00` delivery charge, total, `"Place Order"` clearing the cart, and an order confirmation screen.
- **Resilient States:** Shimmer loading placeholders, empty state, error & offline states with `Retry` buttons, and non-destructive inline retry / snackbar feedback on pagination or refresh errors.
- **Light / Dark Theme:** Material 3 Light and Dark themes with `ThemeExtension`s (`AppColorsExtension`, `AppSizesExtension`) and persisted `ThemeMode`.
- **Observability:** Pluggable `AppLogger`, `AnalyticsTracker`, `AppBlocObserver`, `AppDioInterceptor`, and `AppRouteObserver`.
- **Tests:** 6 focused tests covering JSON model parsing & discount math, cart total calculation, cart cubit persistence/stock cap, 400 ms search debounce (`ProductListBloc`), and `ProductCard` widget rendering/tap.

---

## State Management Chosen & Why

I chose **`flutter_bloc`** (`Bloc` + `Cubit`):

- **`ProductListBloc` (`Bloc`):** Ideal for event-driven flows like search debouncing (`debounce(400ms)` + `restartable()` to cancel stale queries) and pagination concurrency (`droppable()`).
- **`CategoryCubit`, `ProductDetailCubit`, `CartCubit`, `ThemeCubit` (`Cubit`):** Lightweight and concise for straightforward state transitions where event classes aren't needed.
- **Clear Separation & Testability:** UI dispatches events/calls cubit methods and reacts to `@freezed` immutable states via `BlocBuilder` / `BlocConsumer` / `BlocListener`, easily verified with `bloc_test` and `mocktail`.

---

## Folder Structure

```text
lib/
├── main.dart                         # Global error hooks, DI init, Bloc.observer, cart hydration
├── app.dart                          # Root MultiBlocProvider (Cart, Theme) + MaterialApp.router
├── core/
│   ├── di/                           # GetIt + Injectable setup & RegisterModule
│   ├── error/                        # AppException, Dart 3 sealed Failure & Result<T>
│   ├── extensions/                   # BuildContext, double, DioException, SnackBar extensions
│   ├── network/                      # ConnectivityInterceptor, NetworkInfo, ApiErrorHandler
│   ├── observability/                # AppLogger, AnalyticsTracker, Bloc/Dio/Route observers
│   ├── router/                       # AppRoutes enhanced enum, GoRouter config, ErrorPage
│   ├── theme/                        # AppTheme, ThemeCubit, AppColorsExtension, AppSizesExtension
│   └── widgets/                      # EmptyStateView, ShimmerBox
└── features/
    ├── products/
    │   ├── domain/                   # Product, Category, PaginatedProducts, repo & use cases
    │   ├── data/                     # Retrofit ProductApiClient, Freezed models, repo impl
    │   └── presentation/             # ProductListBloc, ProductDetailCubit, CategoryCubit, pages & widgets
    ├── cart/
    │   ├── domain/                   # CartItem, repo & use cases
    │   ├── data/                     # SharedPreferences local data source, models, repo impl
    │   └── presentation/             # CartCubit, CartState, CartPage & widgets
    └── checkout/
        └── presentation/             # CheckoutSummaryPage & OrderSuccessPage
```

---

## Screenshots & Demo

| Product List (Light) | Product List (Dark) | Product Details | Cart | Checkout Summary |
| :---: | :---: | :---: | :---: | :---: |
| ![Product List Light](screenshots/product_list_light.jpg) | ![Product List Dark](screenshots/product_list_dark.jpg) | ![Product Details](screenshots/product_detail.jpg) | ![Cart](screenshots/cart.jpg) | ![Checkout Summary](screenshots/checkout_summary.jpg) |

- **Screen Recordings:** [screenrecords/demo_2.mp4](screenrecords/demo_2.mp4) (latest) · [screenrecords/demo_1.mp4](screenrecords/demo_1.mp4)

---

## Assumptions & Notes

- **Search vs. Category Filter:** DummyJSON provides separate `/products/search` and `/products/category/{slug}` endpoints, so typing a search resets the category filter to `"All"` and selecting a category clears the active search query.
- **Pricing:** `discountedPrice` (`price * (1 - discountPercentage / 100)`) is used consistently across the product grid, details, cart line items, and checkout summary.
- **Incomplete / Optional:** Nothing from the required or bonus feature list is left incomplete.
