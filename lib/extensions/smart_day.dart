import 'package:intl/intl.dart';
import 'package:smart_datetime/datetime_formatters.dart';

extension SmartDay on DateTime {
  // Private helper to check if two dates are the same calendar day
  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Returns a label like "Today", "Tomorrow", "Yesterday", or weekday name
  String formatDayLabel({
    String locale = 'ar',
    bool convertDigits = false, // optional Arabic digits
  }) {
    final now = DateTime.now();
    final tomorrow = now.add(const Duration(days: 1));
    final yesterday = now.subtract(const Duration(days: 1));

    String label;
    if (_isSameDay(this, now)) {
      label = Labels.todayLabel(locale);
    } else if (_isSameDay(this, tomorrow)) {
      label = Labels.tomorrowLabel(locale);
    } else if (_isSameDay(this, yesterday)) {
      label = Labels.yesterdayLabel(locale);
    } else {
      label = DateFormat('EEEE', locale).format(this);
    }

    return convertDigits ? label.formatDigits() : label;
  }

  /// Returns "Today", "Tomorrow", "Yesterday", or full date
  String formatSmartDay({
    bool complete = true,
    String locale = 'ar',
    bool convertDigits = false, // optional Arabic digits
  }) {
    final now = DateTime.now();
    final tomorrow = now.add(const Duration(days: 1));
    final yesterday = now.subtract(const Duration(days: 1));

    String result;
    if (_isSameDay(this, now)) {
      result = Labels.todayLabel(locale);
    } else if (_isSameDay(this, tomorrow)) {
      result = Labels.tomorrowLabel(locale);
    } else if (_isSameDay(this, yesterday)) {
      result = Labels.yesterdayLabel(locale);
    } else {
      result = formatDay(complete: complete, locale: locale);
    }

    return convertDigits ? result.formatDigits() : result;
  }
}
