extension DoubleFormatX on double {
  /// Formats a USD amount with a leading `$` sign and 2 decimal places.
  String get toCurrency => '\$${toStringAsFixed(2)}';

  /// Formats a product rating with 1 decimal place.
  String get toRating => toStringAsFixed(1);
}
