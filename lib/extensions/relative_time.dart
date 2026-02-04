import 'package:intl/intl.dart';
import 'package:smart_datetime/datetime_formatters.dart';

extension RelativeTime on DateTime {
  /// Returns relative time string like "5 s", "2 د", "3 h", or full date if > 7 days
  String showTime({
    String locale = 'ar',
    bool convertDigits = false,
  }) {
    final diff = DateTime.now().difference(this);
    final seconds = diff.inSeconds;

    String value;
    String unit;

    if (seconds < 60) {
      value = seconds.toString();
      switch (locale) {
        case 'en':
          unit = 's';
          break;
        case 'ar':
        default:
          unit = 'ث';
      }
    } else if (seconds < 3600) {
      value = diff.inMinutes.toString();
      switch (locale) {
        case 'en':
          unit = 'm';
          break;
        case 'ar':
        default:
          unit = 'د';
      }
    } else if (seconds < 86400) {
      value = diff.inHours.toString();
      switch (locale) {
        case 'en':
          unit = 'h';
          break;
        case 'ar':
        default:
          unit = 'س';
      }
    } else if (seconds < 604800) {
      value = diff.inDays.toString();
      switch (locale) {
        case 'en':
          unit = 'd';
          break;
        case 'ar':
        default:
          unit = 'ي';
      }
    } else {
      // More than 7 days → full date
      final formatted = DateFormat.yMd(locale).format(this);
      return convertDigits ? formatted.formatDigits() : formatted;
    }

    final result = '$value $unit';
    return convertDigits ? result.formatDigits() : result;
  }
}
