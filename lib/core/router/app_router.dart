import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/cart/presentation/cubit/cart_cubit.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/checkout/presentation/pages/checkout_summary_page.dart';
import '../../features/checkout/presentation/pages/order_success_page.dart';
import '../../features/products/domain/entities/product.dart';
import '../../features/products/presentation/pages/product_detail_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';
import '../observability/app_route_observer.dart';
import '../widgets/error_state_view.dart';
import 'app_routes.dart';

GoRouter createAppRouter({
  required CartCubit cartCubit,
  required AppRouteObserver routeObserver,
}) {
  return GoRouter(
    initialLocation: AppRoutes.products.path,
    observers: [routeObserver],
    routes: [
      GoRoute(
        path: AppRoutes.products.path,
        name: AppRoutes.products.name,
        builder: (context, state) => const ProductListPage(),
      ),
      GoRoute(
        path: AppRoutes.productDetail.path,
        name: AppRoutes.productDetail.name,
        builder: (context, state) {
          final idParam = state.pathParameters['id'];
          final productId = int.tryParse(idParam ?? '');
          if (productId == null) {
            return Scaffold(
              appBar: AppBar(),
              body: ErrorStateView(
                message: 'Invalid product ID.',
                onRetry: () => context.goNamed(AppRoutes.products.name),
                retryLabel: 'Back to Shop',
              ),
            );
          }
          final extra = state.extra;
          return ProductDetailPage(
            productId: productId,
            initialProduct: extra is Product ? extra : null,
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
          if (cartCubit.state.isEmpty) {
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
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Not Found')),
      body: ErrorStateView(
        message: 'We could not find that screen.',
        onRetry: () => context.goNamed(AppRoutes.products.name),
        retryLabel: 'Go Home',
      ),
    ),
  );
}
