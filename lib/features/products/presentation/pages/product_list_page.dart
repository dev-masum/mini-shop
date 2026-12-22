import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../bloc/product_list_bloc.dart';
import '../bloc/product_list_event.dart';
import '../bloc/product_list_state.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/category_chips_bar.dart';
import '../widgets/product_card.dart';
import '../widgets/product_grid_shimmer.dart';
import '../widgets/product_search_bar.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductListBloc>(
      create: (_) =>
          sl<ProductListBloc>()..add(const ProductListEvent.started()),
      child: const _ProductListView(),
    );
  }
}

class _ProductListView extends StatefulWidget {
  const _ProductListView();

  @override
  State<_ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends State<_ProductListView> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >=
        position.maxScrollExtent - AppConstants.paginationScrollThresholdPx) {
      context.read<ProductListBloc>().add(const ProductListEvent.loadMore());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mini Shop',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, mode) {
              final isDark = mode == ThemeMode.dark;
              return IconButton(
                tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                ),
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
              );
            },
          ),
          const CartBadgeButton(),
          const SizedBox(width: 4),
        ],
      ),
      body: BlocListener<ProductListBloc, ProductListState>(
        listenWhen: (prev, curr) =>
            prev.refreshErrorVersion != curr.refreshErrorVersion &&
            curr.refreshFailure != null,
        listener: (context, state) {
          final message = state.refreshFailure!.message;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(message),
                action: SnackBarAction(
                  label: 'Retry',
                  onPressed: () => context
                      .read<ProductListBloc>()
                      .add(const ProductListEvent.refreshed()),
                ),
              ),
            );
        },
        child: Column(
          children: [
            ProductSearchBar(
              controller: _searchController,
              onChanged: (value) => context
                  .read<ProductListBloc>()
                  .add(ProductListEvent.searchQueryChanged(value)),
              onClear: () {
                _searchController.clear();
                context
                    .read<ProductListBloc>()
                    .add(const ProductListEvent.searchQueryChanged(''));
              },
            ),
            BlocBuilder<ProductListBloc, ProductListState>(
              buildWhen: (prev, curr) =>
                  prev.categories != curr.categories ||
                  prev.selectedCategorySlug != curr.selectedCategorySlug,
              builder: (context, state) {
                if (state.categories.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: CategoryChipsBar(
                    categories: state.categories,
                    selectedSlug: state.selectedCategorySlug,
                    onSelected: (slug) {
                      if (_searchController.text.isNotEmpty) {
                        _searchController.clear();
                      }
                      context
                          .read<ProductListBloc>()
                          .add(ProductListEvent.categorySelected(slug));
                    },
                  ),
                );
              },
            ),
            Expanded(
              child: BlocBuilder<ProductListBloc, ProductListState>(
                builder: (context, state) {
                  return switch (state.status) {
                    ProductListStatus.initial ||
                    ProductListStatus.loading =>
                      const ProductGridShimmer(),
                    ProductListStatus.failure => ErrorStateView(
                        isOffline: state.failure is NetworkFailure,
                        message: state.failure?.message ??
                            'Could not load products.',
                        onRetry: () => context
                            .read<ProductListBloc>()
                            .add(const ProductListEvent.retried()),
                      ),
                    ProductListStatus.empty => RefreshIndicator(
                        onRefresh: () async => context
                            .read<ProductListBloc>()
                            .add(const ProductListEvent.refreshed()),
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            const SizedBox(height: 120),
                            EmptyStateView(
                              icon: Icons.search_off_rounded,
                              title: 'No products found',
                              subtitle: state.searchQuery.isNotEmpty
                                  ? 'Try a different keyword for "${state.searchQuery}".'
                                  : 'No items available in this category.',
                            ),
                          ],
                        ),
                      ),
                    ProductListStatus.loaded => RefreshIndicator(
                        onRefresh: () async {
                          final bloc = context.read<ProductListBloc>();
                          bloc.add(const ProductListEvent.refreshed());
                          await bloc.stream.firstWhere(
                            (next) =>
                                next.status != ProductListStatus.loading,
                          );
                        },
                        child: CustomScrollView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: [
                            SliverPadding(
                              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                              sliver: SliverGrid(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  mainAxisExtent: 256,
                                ),
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    final product = state.products[index];
                                    return ProductCard(
                                      product: product,
                                      onTap: () => context.pushNamed(
                                        AppRoutes.productDetail.name,
                                        pathParameters: {
                                          'id': product.id.toString(),
                                        },
                                        extra: product,
                                      ),
                                    );
                                  },
                                  childCount: state.products.length,
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: _PaginationFooter(state: state),
                            ),
                          ],
                        ),
                      ),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaginationFooter extends StatelessWidget {
  const _PaginationFooter({required this.state});

  final ProductListState state;

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(child: CircularProgressIndicator.adaptive()),
      );
    }

    if (state.loadMoreFailure != null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          children: [
            Text(
              state.loadMoreFailure!.message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => context
                  .read<ProductListBloc>()
                  .add(const ProductListEvent.loadMore()),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry loading more'),
            ),
          ],
        ),
      );
    }

    return const SizedBox(height: 24);
  }
}

