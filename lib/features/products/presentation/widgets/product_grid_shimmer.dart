import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/shimmer_box.dart';

class ProductGridShimmer extends StatelessWidget {
  const ProductGridShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 256,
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
