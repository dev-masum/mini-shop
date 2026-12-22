class CurrencyFormatter {
  const CurrencyFormatter._();

  /// Formats a USD amount with a leading `$` sign and 2 decimal places.
  static String format(double amount) => '\$${amount.toStringAsFixed(2)}';
}

