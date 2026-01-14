import 'package:intl/intl.dart';

String formatRupiah(num? value, {bool withSymbol = true}) {
  if (value == null) return withSymbol ? 'Rp 0' : '0';
  final formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: withSymbol ? 'Rp ' : '',
    decimalDigits: 0,
  );
  return formatter.format(value);
}

String formatDate(String? dateString) {
  if (dateString == null || dateString.isEmpty) return '-';
  try {
    final date = DateTime.parse(dateString).toLocal(); 
    return DateFormat('d MMM', 'id_ID').format(date);
  } catch (e) {
    return dateString; 
  }
}

String formatDateDetail(String? dateString) {
  if (dateString == null || dateString.isEmpty) return '-';
  try {
    final date = DateTime.parse(dateString).toLocal();
    return DateFormat('d MMMM yyyy', 'id_ID').format(date);
  } catch (e) {
    return dateString;
  }
}

String formatDateTime(String? dateString) {
  if (dateString == null || dateString.isEmpty) return '-';
  try {
    final date = DateTime.parse(dateString).toLocal();
    return DateFormat('d MMMM yyyy, HH:mm', 'id_ID').format(date);
  } catch (e) {
    return dateString;
  }
}
