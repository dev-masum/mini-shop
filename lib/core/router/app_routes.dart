/// Enhanced enum for all named GoRouter routes.
/// Always navigate via `context.goNamed(AppRoutes.xxx.name, ...)` or
/// `context.pushNamed(AppRoutes.xxx.name, ...)` instead of raw route strings.
enum AppRoutes {
  products('/'),
  productDetail('/product/:id'),
  cart('/cart'),
  checkout('/checkout'),
  orderSuccess('/order-success');

  const AppRoutes(this.path);

  final String path;
}

