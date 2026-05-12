import 'package:intl/intl.dart';

class DateFormatters {
  static final _short = DateFormat('d MMM');
  static final _long = DateFormat('d MMM y');

  static String shortDate(DateTime? value) =>
      value == null ? 'Not set' : _short.format(value);

  static String longDate(DateTime? value) =>
      value == null ? 'Not set' : _long.format(value);
}
