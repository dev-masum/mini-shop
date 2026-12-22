import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../domain/entities/product.dart';
import '../bloc/product_detail_cubit.dart';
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
      create: (_) => sl<ProductDetailCubit>()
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: const [
          CartBadgeButton(),
          SizedBox(width: 4),
        ],
      ),
      body: BlocBuilder<ProductDetailCubit, ProductDetailState>(
        builder: (context, state) {
          return switch (state.status) {
            ProductDetailStatus.loading => const Center(
                child: CircularProgressIndicator.adaptive(),
              ),
            ProductDetailStatus.failure => ErrorStateView(
                isOffline: state.failure is NetworkFailure,
                message: state.failure?.message ?? 'Could not load product.',
                onRetry: () =>
                    context.read<ProductDetailCubit>().load(productId),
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
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.6,
                                        ),
                                      ),
                                    const SizedBox(height: 6),
                                    Text(
                                      product.title,
                                      style: theme.textTheme.headlineSmall
                                          ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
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
                                            const Icon(
                                              Icons.star_rounded,
                                              size: 20,
                                              color: AppColors.ratingStar,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              product.rating.toStringAsFixed(1),
                                              style: theme.textTheme.bodyMedium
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
                                                ? AppColors.success
                                                    .withValues(alpha: 0.14)
                                                : colorScheme.errorContainer,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            product.isInStock
                                                ? 'In Stock (${product.stock})'
                                                : 'Out of Stock',
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                              color: product.isInStock
                                                  ? AppColors.success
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          CurrencyFormatter.format(
                                            product.discountedPrice,
                                          ),
                                          style: theme.textTheme.headlineMedium
                                              ?.copyWith(
                                            color: colorScheme.primary,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        if (product.hasDiscount) ...[
                                          const SizedBox(width: 10),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(bottom: 4),
                                            child: Text(
                                              CurrencyFormatter.format(
                                                product.price,
                                              ),
                                              style: theme.textTheme.titleMedium
                                                  ?.copyWith(
                                                color: colorScheme.outline,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(bottom: 4),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 7,
                                                vertical: 3,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.discountBadge,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                '-${product.discountPercentage.round()}%',
                                                style: theme
                                                    .textTheme.labelSmall
                                                    ?.copyWith(
                                                  color: Colors.white,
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
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      product.description,
                                      style:
                                          theme.textTheme.bodyLarge?.copyWith(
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
                                color: colorScheme.outlineVariant
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                          child: FilledButton.icon(
                            onPressed: product.isInStock
                                ? () {
                                    final added = context
                                        .read<CartCubit>()
                                        .addToCart(product);
                                    ScaffoldMessenger.of(context)
                                      ..hideCurrentSnackBar()
                                      ..showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            added
                                                ? '${product.title} added to cart'
                                                : 'Maximum available stock reached',
                                          ),
                                          action: added
                                              ? SnackBarAction(
                                                  label: 'View Cart',
                                                  onPressed: () =>
                                                      context.pushNamed(
                                                    AppRoutes.cart.name,
                                                  ),
                                                )
                                              : null,
                                        ),
                                      );
                                  }
                                : null,
                            icon: const Icon(Icons.add_shopping_cart_rounded),
                            label: Text(
                              product.isInStock
                                  ? 'Add to Cart'
                                  : 'Out of Stock',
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

