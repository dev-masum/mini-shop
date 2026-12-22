import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/cart_total_bar.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.isEmpty) {
            return EmptyStateView(
              icon: Icons.shopping_cart_outlined,
              title: 'Your cart is empty',
              subtitle:
                  'Browse products and add your favorites to get started.',
              action: FilledButton(
                onPressed: () => context.goNamed(AppRoutes.products.name),
                style: FilledButton.styleFrom(minimumSize: const Size(180, 46)),
                child: const Text('Start Shopping'),
              ),
            );
          }

          final cartCubit = context.read<CartCubit>();
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  itemCount: state.items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return CartItemTile(
                      item: item,
                      onIncrement: () {
                        final ok = cartCubit.incrementQuantity(item.productId);
                        if (!ok) {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Maximum available stock reached',
                                ),
                              ),
                            );
                        }
                      },
                      onDecrement: () =>
                          cartCubit.decrementQuantity(item.productId),
                      onRemove: () => cartCubit.removeItem(item.productId),
                    );
                  },
                ),
              ),
              CartTotalBar(
                subtotal: state.subtotal,
                deliveryCharge: state.deliveryCharge,
                grandTotal: state.grandTotal,
                onCheckout: () => context.pushNamed(AppRoutes.checkout.name),
              ),
            ],
          );
        },
      ),
    );
  }
}
