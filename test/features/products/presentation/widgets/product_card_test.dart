import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop/features/products/domain/entities/product.dart';
import 'package:mini_shop/features/products/presentation/widgets/product_card.dart';

void main() {
  testWidgets(
    'ProductCard renders title, discounted price, rating, and handles tap',
    (tester) async {
      var tapped = false;
      const product = Product(
        id: 7,
        title: 'Noise Cancelling Headphones',
        description: 'Great sound',
        category: 'audio',
        price: 100,
        discountPercentage: 25,
        rating: 4.6,
        stock: 8,
        thumbnail: 'https://cdn.dummyjson.com/headphones.png',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 190,
              height: 260,
              child: ProductCard(product: product, onTap: () => tapped = true),
            ),
          ),
        ),
      );

      expect(find.text('Noise Cancelling Headphones'), findsOneWidget);
      expect(find.text('\$75.00'), findsOneWidget);
      expect(find.text('4.6'), findsOneWidget);
      expect(find.text('-25%'), findsOneWidget);

      await tester.tap(find.byType(ProductCard));
      expect(tapped, isTrue);
    },
  );
}
