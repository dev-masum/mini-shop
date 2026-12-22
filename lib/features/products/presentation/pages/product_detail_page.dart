import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/extensions/double_extension.dart';
import '../../../../core/extensions/snackbar_context_extension.dart';
import '../../../../core/extensions/theme_context_extension.dart';
import '../../../../core/router/error_page.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../domain/entities/product.dart';
import '../bloc/product_detail_cubit.dart';
import '../bloc/product_detail_state.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/product_image_gallery.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({
    super.key,
    required this.productId,
    this.initialProduct,
  });

  final int productId;
  final Product? initialProduct;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductDetailCubit>(
      create: (_) =>
          sl<ProductDetailCubit>()
            ..load(productId, initialProduct: initialProduct),
      child: _ProductDetailView(productId: productId),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  const _ProductDetailView({required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    final colors = context.appColors;
    final sizes = context.appSizes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: const [CartBadgeButton(), SizedBox(width: 4)],
      ),
      body: BlocBuilder<ProductDetailCubit, ProductDetailState>(
        builder: (context, state) {
          return switch (state.status) {
            ProductDetailStatus.loading => const Center(
              child: CircularProgressIndicator.adaptive(),
            ),
            ProductDetailStatus.failure => ErrorPage(
              isOffline: state.failure is NetworkFailure,
              message: state.failure?.message ?? 'Could not load product.',
              onRetry: () => context.read<ProductDetailCubit>().load(productId),
            ),
            ProductDetailStatus.loaded => Builder(
              builder: (context) {
                final product = state.product!;
                return Column(
                  children: [
                    if (state.isRefreshing)
                      const LinearProgressIndicator(minHeight: 2),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProductImageGallery(
                              productId: product.id,
                              images: product.galleryImages,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (product.brand != null &&
                                      product.brand!.isNotEmpty)
                                    Text(
                                      product.brand!.toUpperCase(),
                                      style: textTheme.labelMedium
                                          ?.copyWith(
                                            color: colorScheme.primary,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.6,
                                          ),
                                    ),
                                  const SizedBox(height: 6),
                                  Text(
                                    product.title,
                                    style: textTheme.headlineSmall
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 12,
                                    runSpacing: 8,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.star_rounded,
                                            size: 20,
                                            color: colors.ratingStar,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            product.rating.toRating,
                                            style: textTheme.bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: product.isInStock
                                              ? colors.successContainer
                                              : colorScheme.errorContainer,
                                          borderRadius: BorderRadius.circular(
                                            sizes.radiusPill,
                                          ),
                                        ),
                                        child: Text(
                                          product.isInStock
                                              ? 'In Stock (${product.stock})'
                                              : 'Out of Stock',
                                          style: textTheme.labelMedium
                                              ?.copyWith(
                                                color: product.isInStock
                                                    ? colors.success
                                                    : colorScheme
                                                          .onErrorContainer,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        product.discountedPrice.toCurrency,
                                        style: textTheme.headlineMedium
                                            ?.copyWith(
                                              color: colorScheme.primary,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      if (product.hasDiscount) ...[
                                        const SizedBox(width: 10),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 4,
                                          ),
                                          child: Text(
                                            product.price.toCurrency,
                                            style: textTheme.titleMedium
                                                ?.copyWith(
                                                  color: colorScheme.outline,
                                                  decoration: TextDecoration
                                                      .lineThrough,
                                                ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 4,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 7,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: colors.discountBadge,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    sizes.radiusSm,
                                                  ),
                                            ),
                                            child: Text(
                                              '-${product.discountPercentage.round()}%',
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                    color:
                                                        colors.onDiscountBadge,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    'Description',
                                    style: textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    product.description,
                                    style: textTheme.bodyLarge?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      height: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SafeArea(
                      top: false,
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          border: Border(
                            top: BorderSide(
                              color: colorScheme.outlineVariant.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ),
                        child: FilledButton.icon(
                          onPressed: product.isInStock
                              ? () {
                                  final added = context
                                      .read<CartCubit>()
                                      .addToCart(product);
                                  context.showSnackBar(
                                    added
                                        ? '${product.title} added to cart'
                                        : 'Maximum available stock reached',
                                    actionLabel: added ? 'View Cart' : null,
                                    onAction: added
                                        ? () => context.pushNamed(
                                              AppRoutes.cart.name,
                                            )
                                        : null,
                                  );
                                }
                              : null,
                          icon: const Icon(Icons.add_shopping_cart_rounded),
                          label: Text(
                            product.isInStock ? 'Add to Cart' : 'Out of Stock',
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          };
        },
      ),
    );
  }
}
