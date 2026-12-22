import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop/features/products/data/models/category_model.dart';
import 'package:mini_shop/features/products/data/models/paginated_products_model.dart';
import 'package:mini_shop/features/products/data/models/product_model.dart';

void main() {
  group('ProductModel parsing', () {
    test('parses complete JSON and computes discountedPrice accurately', () {
      final json = <String, dynamic>{
        'id': 1,
        'title': 'Essence Mascara',
        'description': 'Volumizing mascara',
        'category': 'beauty',
        'price': 10,
        'discountPercentage': 20,
        'rating': 4.5,
        'stock': 12,
        'brand': 'Essence',
        'thumbnail': 'https://cdn.dummyjson.com/thumb.png',
        'images': ['https://cdn.dummyjson.com/img1.png'],
      };

      final entity = ProductModel.fromJson(json).toEntity();

      expect(entity.id, 1);
      expect(entity.title, 'Essence Mascara');
      expect(entity.price, 10.0);
      expect(entity.discountPercentage, 20.0);
      expect(entity.discountedPrice, closeTo(8.0, 0.0001));
      expect(entity.brand, 'Essence');
      expect(entity.hasDiscount, isTrue);
      expect(entity.isInStock, isTrue);
      expect(entity.galleryImages, ['https://cdn.dummyjson.com/img1.png']);
    });

    test('handles missing/null brand and empty images gracefully', () {
      final json = <String, dynamic>{
        'id': 2,
        'title': 'Green Apple',
        'price': 1.99,
        'discountPercentage': 0,
        'rating': 4,
        'stock': 0,
        'thumbnail': 'https://cdn.dummyjson.com/apple.png',
      };

      final entity = ProductModel.fromJson(json).toEntity();

      expect(entity.brand, isNull);
      expect(entity.hasDiscount, isFalse);
      expect(entity.isInStock, isFalse);
      expect(entity.discountedPrice, 1.99);
      expect(entity.galleryImages, ['https://cdn.dummyjson.com/apple.png']);
    });

    test('parses CategoryModel and PaginatedProductsModel.hasMore', () {
      final category = CategoryModel.fromJson({
        'slug': 'smartphones',
        'name': 'Smartphones',
        'url': 'https://dummyjson.com/products/category/smartphones',
      }).toEntity();

      expect(category.slug, 'smartphones');
      expect(category.name, 'Smartphones');

      final page = PaginatedProductsModel.fromJson({
        'products': [
          {
            'id': 1,
            'title': 'Phone',
            'price': 100,
          },
        ],
        'total': 25,
        'skip': 0,
        'limit': 10,
      }).toEntity();

      expect(page.items.length, 1);
      expect(page.hasMore, isTrue);
    });
  });
}

