import 'package:intl/intl.dart';

/// Formats dates for display, e.g. "May 23, 2024".
abstract final class DateFormatter {
  static const String _locale = 'en_US';

  static final DateFormat _date = DateFormat.yMMMd(_locale);

  static String format(DateTime date) => _date.format(date.toLocal());
}
