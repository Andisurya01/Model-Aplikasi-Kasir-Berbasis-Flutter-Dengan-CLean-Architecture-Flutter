import 'package:intl/intl.dart';

/// 💰 Format angka ke Rupiah
String formatRupiah(num? value, {bool withSymbol = true}) {
  if (value == null) return withSymbol ? 'Rp 0' : '0';
  final formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: withSymbol ? 'Rp ' : '',
    decimalDigits: 0,
  );
  return formatter.format(value);
}

/// 📅 Format tanggal ISO 8601 → d MMMM yyyy
/// Contoh: 2025-08-20T16:25:35.204Z → 20 Agustus 2025
String formatDate(String? dateString) {
  print("Formatting date: $dateString");
  if (dateString == null || dateString.isEmpty) return '-';
  try {
    final date = DateTime.parse(dateString).toLocal(); // ubah ke zona waktu lokal
    return DateFormat('d MMM', 'id_ID').format(date);
  } catch (e) {
    print("Error formatting date: $e");
    return dateString; // fallback jika gagal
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

/// ⏰ Format tanggal + jam (ISO 8601)
/// Contoh: 2025-08-20T16:25:35.204Z → 20 Agustus 2025, 23:25
String formatDateTime(String? dateString) {
  if (dateString == null || dateString.isEmpty) return '-';
  try {
    final date = DateTime.parse(dateString).toLocal();
    return DateFormat('d MMMM yyyy, HH:mm', 'id_ID').format(date);
  } catch (e) {
    return dateString;
  }
}
