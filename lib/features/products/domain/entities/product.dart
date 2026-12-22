import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';

@freezed
abstract class Product with _$Product {
  const Product._();

  const factory Product({
    required int id,
    required String title,
    required String description,
    required String category,
    required double price,
    required double discountPercentage,
    required double rating,
    required int stock,
    String? brand,
    required String thumbnail,
    @Default(<String>[]) List<String> images,
  }) = _Product;

  double get discountedPrice {
    if (discountPercentage <= 0) return price;
    final factor = (100 - discountPercentage.clamp(0, 100)) / 100;
    return price * factor;
  }

  bool get hasDiscount => discountPercentage > 0;
  bool get isInStock => stock > 0;

  List<String> get galleryImages =>
      images.isNotEmpty ? images : <String>[thumbnail];
}

