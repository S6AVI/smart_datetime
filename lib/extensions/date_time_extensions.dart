import 'package:intl/intl.dart';
import 'package:smart_datetime/datetime_formatters.dart';

extension DateTimeExtensions on DateTime {
  /// Checks whether the current DateTime represents
  /// the same calendar day as another DateTime
  bool isSameDate(DateTime? other) {
    if (other == null) return false;
    return year == other.year && month == other.month && day == other.day;
  }

  String formatHour({
    bool complete = true,
    String locale = 'ar',
    bool convertDigits = false,
    bool use24h = false,
  }) {
    final pattern = use24h ? 'HH:mm' : 'h:mm a';
    final formatted = DateFormat(pattern, locale).format(this);
    return convertDigits ? formatted.formatDigits() : formatted;
  }

  /// Format exact time
  String formatTime({
    bool complete = true,
    String locale = 'ar',
    bool convertDigits = false,
  }) {
    final formatter = complete
        ? DateFormat('dd MMMM، h:mm a', locale)
        : DateFormat('hh:mm a', locale);
    final formatted = formatter.format(this);
    return convertDigits ? formatted.formatDigits() : formatted;
  }

  /// Format day
  String formatDay({
    bool complete = true,
    String locale = 'ar',
    bool convertDigits = false,
  }) {
    final formatter = complete
        ? DateFormat('dd MMMM، yyyy', locale)
        : DateFormat('EEEE، dd MMMM', locale);
    final formatted = formatter.format(this);
    return convertDigits ? formatted.formatDigits() : formatted;
  }

  /// Format in yyyy-MM-dd
  String formatYMD({String locale = 'ar', bool convertDigits = false}) {
    final formatter = DateFormat('yyyy-MM-dd', locale);
    final formatted = formatter.format(this);
    return convertDigits ? formatted.formatDigits() : formatted;
  }

  /// Format in dd/MM/yyyy
  String formatDMY({String locale = 'ar', bool convertDigits = false}) {
    final formatter = DateFormat('dd/MM/yyyy', locale);
    final formatted = formatter.format(this);
    return convertDigits ? formatted.formatDigits() : formatted;
  }
}
