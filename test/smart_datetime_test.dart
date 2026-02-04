import 'package:intl/date_symbol_data_local.dart';
import 'package:test/test.dart';
import 'package:smart_datetime/extensions/date_time_extensions.dart';
import 'package:smart_datetime/extensions/relative_time.dart';
import 'package:smart_datetime/extensions/smart_day.dart';
import 'package:smart_datetime/constants/labels.dart';

void main() async {
  // Initialize locales for intl
  await initializeDateFormatting('ar');
  await initializeDateFormatting('en');

  group('DateTimeExtensions', () {
    final now = DateTime.now();
    final yesterday = now.subtract(Duration(days: 1));

    test('isSameDate correctly identifies same date', () {
      expect(now.isSameDate(now), isTrue);
      expect(now.isSameDate(yesterday), isFalse);
      expect(now.isSameDate(null), isFalse);
    });

    test('formatTime respects locale and convertDigits', () {
      final dt = DateTime(2026, 2, 3, 15, 30);

      // Arabic locale (12-hour by default)
      expect(dt.formatTime(locale: 'ar', convertDigits: true), contains('٣:٣٠'));
      expect(dt.formatTime(locale: 'ar', convertDigits: false), contains('3:30'));

      // English locale
      expect(dt.formatTime(locale: 'en', convertDigits: false), contains('3:30 PM'));
      expect(dt.formatTime(locale: 'en', convertDigits: true), contains('٣:٣٠ PM'));
    });

    test('formatDay respects locale and convertDigits', () {
      final dt = DateTime(2026, 2, 3);

      expect(dt.formatDay(locale: 'ar', convertDigits: true), contains('٢٠٢٦'));
      expect(dt.formatDay(locale: 'ar', convertDigits: false), contains('2026'));
      expect(dt.formatDay(locale: 'en', convertDigits: false), contains('2026'));
    });

    test('formatHour respects locale and convertDigits', () {
      final dt = DateTime(2026, 2, 3, 15, 30);

      expect(dt.formatHour(locale: 'ar', convertDigits: true), contains('٣:٣٠'));
      expect(dt.formatHour(locale: 'ar', convertDigits: false), contains('3:30'));
      expect(dt.formatHour(locale: 'en', convertDigits: false), contains('3:30 PM'));
    });

    test('formatYMD and formatDMY respect convertDigits', () {
      final dt = DateTime(2026, 2, 3);

      expect(dt.formatYMD(convertDigits: false), '2026-02-03');
      expect(dt.formatYMD(convertDigits: true), '٢٠٢٦-٠٢-٠٣');

      expect(dt.formatDMY(convertDigits: false), '03/02/2026');
      expect(dt.formatDMY(convertDigits: true), '٠٣/٠٢/٢٠٢٦');
    });
  });

  group('RelativeTime', () {
    final now = DateTime.now();

    test('showTime returns correct relative units with convertDigits', () {
      // seconds
      expect(now.showTime(locale: 'ar', convertDigits: true), contains('ث'));
      expect(now.showTime(locale: 'en', convertDigits: false), contains('s'));

      // minutes
      final fiveMinAgo = now.subtract(Duration(minutes: 5));
      expect(fiveMinAgo.showTime(locale: 'ar', convertDigits: true), contains('د'));
      expect(fiveMinAgo.showTime(locale: 'en', convertDigits: false), contains('m'));

      // hours
      final twoHoursAgo = now.subtract(Duration(hours: 2));
      expect(twoHoursAgo.showTime(locale: 'ar', convertDigits: true), contains('س'));
      expect(twoHoursAgo.showTime(locale: 'en', convertDigits: false), contains('h'));

      // days
      final threeDaysAgo = now.subtract(Duration(days: 3));
      expect(threeDaysAgo.showTime(locale: 'ar', convertDigits: true), contains('ي'));
      expect(threeDaysAgo.showTime(locale: 'en', convertDigits: false), contains('d'));
    });
  });

  group('SmartDay', () {
    final now = DateTime.now();
    final tomorrow = now.add(Duration(days: 1));
    final yesterday = now.subtract(Duration(days: 1));
    final lastWeek = now.subtract(Duration(days: 7));

    test('formatDayLabel returns correct labels with convertDigits', () {
      expect(now.formatDayLabel(locale: 'ar', convertDigits: true), Labels.todayLabel('ar'));
      expect(tomorrow.formatDayLabel(locale: 'ar', convertDigits: true), Labels.tomorrowLabel('ar'));
      expect(yesterday.formatDayLabel(locale: 'ar', convertDigits: true), Labels.yesterdayLabel('ar'));

      expect(now.formatDayLabel(locale: 'en', convertDigits: false), Labels.todayLabel('en'));
    });

    test('formatSmartDay returns labels or formatted day with convertDigits', () {
      expect(now.formatSmartDay(locale: 'ar', convertDigits: true), Labels.todayLabel('ar'));
      expect(tomorrow.formatSmartDay(locale: 'ar', convertDigits: true), Labels.tomorrowLabel('ar'));
      expect(yesterday.formatSmartDay(locale: 'ar', convertDigits: true), Labels.yesterdayLabel('ar'));

      final formatted = lastWeek.formatSmartDay(locale: 'ar', convertDigits: true);
      final year = lastWeek.year.toString();
      final arabicYear = year.replaceAllMapped(RegExp(r'\d'), (m) => '٠١٢٣٤٥٦٧٨٩'[int.parse(m[0]!)] );
      expect(formatted, contains(arabicYear));
    });
  });
}
