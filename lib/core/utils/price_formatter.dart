import 'package:intl/intl.dart';

/// Formats prices for display. All prices are in US dollars.
abstract final class PriceFormatter {
  static const String _currencyCode = 'USD';
  static const String _locale = 'en_US';

  static final NumberFormat _format = NumberFormat.simpleCurrency(
    locale: _locale,
    name: _currencyCode,
  );

  /// `9.99` → `$9.99`, `10` → `$10.00`, `1299.5` → `$1,299.50`.
  static String format(double price) => _format.format(price);
}
