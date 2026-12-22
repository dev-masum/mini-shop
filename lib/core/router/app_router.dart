import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/cart/presentation/cubit/cart_cubit.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/checkout/presentation/pages/checkout_summary_page.dart';
import '../../features/checkout/presentation/pages/order_success_page.dart';
import '../../features/products/domain/entities/product.dart';
import '../../features/products/presentation/bloc/product_detail_cubit.dart';
import '../../features/products/presentation/bloc/product_list_bloc.dart';
import '../../features/products/presentation/bloc/product_list_event.dart';
import '../../features/products/presentation/cubit/category_cubit.dart';
import '../../features/products/presentation/pages/product_detail_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';
import '../di/injection.dart';
import '../observability/app_route_observer.dart';
import 'app_routes.dart';
import 'error_page.dart';

GoRouter createAppRouter({
  required AppRouteObserver routeObserver,
}) {
  return GoRouter(
    initialLocation: AppRoutes.products.path,
    observers: [routeObserver],
    routes: [
      GoRoute(
        path: AppRoutes.products.path,
        name: AppRoutes.products.name,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider<ProductListBloc>(
              create: (_) =>
                  sl<ProductListBloc>()..add(const ProductListEvent.started()),
            ),
            BlocProvider<CategoryCubit>(
              create: (_) => sl<CategoryCubit>()..loadCategories(),
            ),
          ],
          child: const ProductListPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.productDetail.path,
        name: AppRoutes.productDetail.name,
        builder: (context, state) {
          final idParam = state.pathParameters['id'];
          final productId = int.tryParse(idParam ?? '');
          if (productId == null) {
            return ErrorPage(
              message: 'Invalid product ID.',
              onRetry: () => context.goNamed(AppRoutes.products.name),
              retryLabel: 'Back to Shop',
            );
          }
          final extra = state.extra;
          final initialProduct = extra is Product ? extra : null;
          return BlocProvider<ProductDetailCubit>(
            create: (_) => sl<ProductDetailCubit>()
              ..load(productId, initialProduct: initialProduct),
            child: ProductDetailPage(productId: productId),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.cart.path,
        name: AppRoutes.cart.name,
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: AppRoutes.checkout.path,
        name: AppRoutes.checkout.name,
        redirect: (context, state) {
          if (context.read<CartCubit>().state.isEmpty) {
            return AppRoutes.cart.path;
          }
          return null;
        },
        builder: (context, state) => const CheckoutSummaryPage(),
      ),
      GoRoute(
        path: AppRoutes.orderSuccess.path,
        name: AppRoutes.orderSuccess.name,
        builder: (context, state) => const OrderSuccessPage(),
      ),
    ],
    errorBuilder: (context, state) => ErrorPage(
      message: 'We could not find that screen.',
      onRetry: () => context.goNamed(AppRoutes.products.name),
      retryLabel: 'Go Home',
    ),
  );
}
