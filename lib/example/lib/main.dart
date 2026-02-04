import 'package:intl/date_symbol_data_local.dart';
import 'package:smart_datetime/datetime_formatters.dart';

void main() async {
  // Initialize locales
  await initializeDateFormatting('en');
  await initializeDateFormatting('ar');

  final now = DateTime.now();
  final yesterday = now.subtract(const Duration(days: 1));
  final tomorrow = now.add(const Duration(days: 1));
  final pastDate = now.subtract(const Duration(days: 10));

  // Time formatting
  print('Current time (en): ${now.formatTime(locale: "en")}');
  print(
    'Current time (ar, Arabic digits): ${now.formatTime(locale: "ar", convertDigits: true)}',
  );

  // Date formatting
  print('Date YMD: ${now.formatYMD()}');
  print('Date DMY (Arabic digits): ${now.formatDMY(convertDigits: true)}');

  // Smart day labels
  print('Today: ${now.formatSmartDay(locale: "ar", convertDigits: true)}');
  print(
    'Tomorrow: ${tomorrow.formatSmartDay(locale: "ar", convertDigits: true)}',
  );
  print(
    'Yesterday: ${yesterday.formatSmartDay(locale: "ar", convertDigits: true)}',
  );
  print(
    'Past date: ${pastDate.formatSmartDay(locale: "ar", convertDigits: true)}',
  );

  // Relative time
  print('Now: ${now.showTime(locale: "en")}');
  print(
    '5 minutes ago: ${now.subtract(const Duration(minutes: 5)).showTime(locale: "ar", convertDigits: true)}',
  );
  print(
    '2 hours ago: ${now.subtract(const Duration(hours: 2)).showTime(locale: "ar", convertDigits: true)}',
  );
  print(
    '3 days ago: ${now.subtract(const Duration(days: 3)).showTime(locale: "ar", convertDigits: true)}',
  );
}
