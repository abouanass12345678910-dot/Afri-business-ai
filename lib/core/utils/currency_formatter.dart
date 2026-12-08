import 'package:intl/intl.dart';

/// Formate les montants en FCFA (devise principale d'AFRI BUSINESS AI).
class CurrencyFormatter {
  CurrencyFormatter._();

  static String formatFcfa(num amount, {String locale = 'fr_FR'}) {
    final formatter = NumberFormat('#,##0', locale);
    final rounded = amount.round();
    return '${formatter.format(rounded)} FCFA';
  }
}
