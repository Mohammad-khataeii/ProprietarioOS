import 'package:intl/intl.dart';

class MoneyFormatters {
  static final _eur = NumberFormat.currency(symbol: 'EUR ', decimalDigits: 0);

  static String eur(num? amount) =>
      amount == null ? 'Not set' : _eur.format(amount);
}
