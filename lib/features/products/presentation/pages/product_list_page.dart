import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/extensions/snackbar_context_extension.dart';
import '../../../../core/extensions/theme_context_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/error_page.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../bloc/product_list_bloc.dart';
import '../bloc/product_list_event.dart';
import '../bloc/product_list_state.dart';
import '../cubit/category_cubit.dart';
import '../cubit/category_state.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/category_chips_bar.dart';
import '../widgets/product_card.dart';
import '../widgets/product_grid_shimmer.dart';
import '../widgets/product_search_bar.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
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
    if (position.pixels >= position.maxScrollExtent - 300.0) {
      context.read<ProductListBloc>().add(const ProductListEvent.loadMore());
    }
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<ProductListBloc>();
    final categoryCubit = context.read<CategoryCubit>();
    if (categoryCubit.state.categories.isEmpty) {
      categoryCubit.loadCategories();
    }
    bloc.add(const ProductListEvent.refreshed());
    await bloc.stream.firstWhere(
      (next) => switch (next) {
        ProductListLoaded(:final isRefreshing) => !isRefreshing,
        ProductListEmpty(:final isRefreshing) => !isRefreshing,
        _ => true,
      },
      orElse: () => bloc.state,
    );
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
                tooltip:
                    isDark ? 'Switch to light mode' : 'Switch to dark mode',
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
      body: MultiBlocListener(
        listeners: [
          BlocListener<ProductListBloc, ProductListState>(
            listenWhen: (prev, curr) =>
                curr is ProductListLoaded &&
                curr.refreshFailure != null &&
                (prev is! ProductListLoaded ||
                    prev.refreshErrorVersion != curr.refreshErrorVersion),
            listener: (context, state) {
              if (state is! ProductListLoaded || state.refreshFailure == null) {
                return;
              }
              context.showSnackBar(
                state.refreshFailure!.message,
                actionLabel: 'Retry',
                onAction: () => context.read<ProductListBloc>().add(
                      const ProductListEvent.refreshed(),
                    ),
              );
            },
          ),
          BlocListener<CategoryCubit, CategoryState>(
            listenWhen: (prev, curr) => prev.selectedSlug != curr.selectedSlug,
            listener: (context, state) {
              if (_searchController.text.isNotEmpty &&
                  state.selectedSlug != null) {
                _searchController.clear();
              }
              context.read<ProductListBloc>().add(
                    ProductListEvent.categorySelected(state.selectedSlug),
                  );
            },
          ),
        ],
        child: Column(
          children: [
            ProductSearchBar(
              controller: _searchController,
              onChanged: (value) {
                if (value.trim().isNotEmpty) {
                  context.read<CategoryCubit>().clearSelection();
                }
                context.read<ProductListBloc>().add(
                      ProductListEvent.searchQueryChanged(value),
                    );
              },
              onClear: () {
                _searchController.clear();
                context.read<ProductListBloc>().add(
                      const ProductListEvent.searchQueryChanged(''),
                    );
              },
            ),
            BlocBuilder<CategoryCubit, CategoryState>(
              builder: (context, categoryState) {
                if (categoryState.categories.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: CategoryChipsBar(
                    categories: categoryState.categories,
                    selectedSlug: categoryState.selectedSlug,
                    onSelected: (slug) {
                      if (_searchController.text.isNotEmpty) {
                        _searchController.clear();
                      }
                      final categoryCubit = context.read<CategoryCubit>();
                      if (slug == categoryState.selectedSlug) {
                        context.read<ProductListBloc>().add(
                              ProductListEvent.categorySelected(slug),
                            );
                      } else {
                        categoryCubit.selectCategory(slug);
                      }
                    },
                  ),
                );
              },
            ),
            Expanded(
              child: BlocBuilder<ProductListBloc, ProductListState>(
                builder: (context, state) {
                  return switch (state) {
                    ProductListInitial() ||
                    ProductListLoading() =>
                      const ProductGridShimmer(),
                    ProductListFailure(:final failure) => ErrorPage(
                        isOffline: failure is NetworkFailure,
                        message: failure.message,
                        onRetry: () {
                          context.read<ProductListBloc>().add(
                            const ProductListEvent.retried(),
                          );
                          final categoryCubit = context.read<CategoryCubit>();
                          if (categoryCubit.state.categories.isEmpty) {
                            categoryCubit.loadCategories();
                          }
                        },
                      ),
                    ProductListEmpty(:final searchQuery) => RefreshIndicator(
                        onRefresh: _onRefresh,
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            const SizedBox(height: 120),
                            EmptyStateView(
                              icon: Icons.search_off_rounded,
                              title: 'No products found',
                              subtitle: searchQuery.isNotEmpty
                                  ? 'Try a different keyword for "$searchQuery".'
                                  : 'No items available in this category.',
                            ),
                          ],
                        ),
                      ),
                    ProductListLoaded() => RefreshIndicator(
                        onRefresh: _onRefresh,
                        child: CustomScrollView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: [
                            SliverPadding(
                              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                              sliver: SliverGrid(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: context.appSizes.md,
                                  mainAxisSpacing: context.appSizes.md,
                                  mainAxisExtent:
                                      context.appSizes.gridMainAxisExtent,
                                ),
                                delegate: SliverChildBuilderDelegate((
                                  context,
                                  index,
                                ) {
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
                                }, childCount: state.products.length),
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

  final ProductListLoaded state;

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
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.error,
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => context.read<ProductListBloc>().add(
                    const ProductListEvent.loadMore(),
                  ),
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
