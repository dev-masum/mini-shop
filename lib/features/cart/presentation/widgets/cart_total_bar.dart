import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/double_extension.dart';
import '../../../../core/extensions/theme_context_extension.dart';

class CartTotalBar extends StatelessWidget {
  const CartTotalBar({
    super.key,
    required this.subtotal,
    required this.deliveryCharge,
    required this.grandTotal,
    required this.onCheckout,
  });

  final double subtotal;
  final double deliveryCharge;
  final double grandTotal;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: colorScheme.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _PriceRow(label: 'Subtotal', value: subtotal.toCurrency),
            const SizedBox(height: 6),
            _PriceRow(label: 'Delivery', value: deliveryCharge.toCurrency),
            const Divider(height: 20),
            Row(
              children: [
                Text(
                  'Total',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  grandTotal.toCurrency,
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: onCheckout,
              child: const Text('Proceed to Checkout'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Row(
      children: [
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
