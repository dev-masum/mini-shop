import 'package:freezed_annotation/freezed_annotation.dart';

import 'product.dart';

part 'paginated_products.freezed.dart';

/// Pure domain representation of a paginated product response.
/// Named `PaginatedProducts` to avoid confusion with UI `Page` widgets.
@freezed
abstract class PaginatedProducts with _$PaginatedProducts {
  const PaginatedProducts._();

  const factory PaginatedProducts({
    required List<Product> items,
    required int total,
    required int skip,
    required int limit,
  }) = _PaginatedProducts;

  bool get hasMore => (skip + items.length) < total;
}

