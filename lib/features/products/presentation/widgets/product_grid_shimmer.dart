import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/theme_context_extension.dart';
import '../../../../core/widgets/shimmer_box.dart';

class ProductGridShimmer extends StatelessWidget {
  const ProductGridShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final sizes = context.appSizes;
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(sizes.lg, sizes.sm, sizes.lg, sizes.xl),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: sizes.md,
        mainAxisSpacing: sizes.md,
        mainAxisExtent: sizes.gridMainAxisExtent,
      ),
      itemCount: itemCount,
      itemBuilder: (_, _) => const Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ShimmerBox(width: double.infinity, borderRadius: 0),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerBox(width: double.infinity, height: 14),
                  SizedBox(height: 6),
                  ShimmerBox(width: 90, height: 14),
                  SizedBox(height: 8),
                  ShimmerBox(width: 110, height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
