# smart_datetime

A Dart/Flutter package to extend `DateTime` with powerful formatting and relative time utilities.  
Supports Arabic and English locales, smart day labels (Today, Tomorrow, Yesterday), and optional Arabic numerals.

---

## Features

- Format dates in multiple styles:
    - Full day: `dd MMMM، yyyy` (e.g., `03 February، 2026`)
    - Short formats: `yyyy-MM-dd`, `dd/MM/yyyy`
    - Time formats: `h:mm a`, `hh:mm a`
- Smart day labels: `Today`, `Tomorrow`, `Yesterday` automatically
- Relative time: `5 s ago`, `3 h ago`, etc., localized in Arabic or English
- Optional Arabic numerals conversion (`convertDigits: true`)

---

## Installation

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  datetime_formatters: 0.0.1
    
```

Then import:

```dart
import 'package:smart_datetime/datetime_formatters.dart';
```
 
---

## Usage


```dart
DateTimeExtensions
final dt = DateTime(2026, 2, 3, 15, 30);

// Format time
print(dt.formatTime(locale: 'ar', convertDigits: true)); // ٣:٣٠ م
print(dt.formatTime(locale: 'en', convertDigits: false)); // 3:30 PM

// Format day
print(dt.formatDay(locale: 'ar', convertDigits: true)); // ٠٣ فبراير، ٢٠٢٦
print(dt.formatDay(locale: 'en')); // 03 February, 2026

// Format hour
print(dt.formatHour(locale: 'ar', convertDigits: false)); // 3:30
print(dt.formatHour(locale: 'en')); // 3:30 PM

// Format YMD / DMY
print(dt.formatYMD(convertDigits: true)); // ٢٠٢٦-٠٢-٠٣
print(dt.formatDMY(convertDigits: true)); // ٠٣/٠٢/٢٠٢٦

// Check if same date
final now = DateTime.now();
print(dt.isSameDate(now)); // false

SmartDay
final today = DateTime.now();
final tomorrow = today.add(Duration(days: 1));
final lastWeek = today.subtract(Duration(days: 7));

print(today.formatDayLabel(locale: 'ar', convertDigits: true)); // اليوم
print(tomorrow.formatSmartDay(locale: 'en')); // Tomorrow
print(lastWeek.formatSmartDay(locale: 'ar', convertDigits: true)); // ٢٠٢٦-٠١-٢٧

RelativeTime
final fiveMinutesAgo = DateTime.now().subtract(Duration(minutes: 5));

print(fiveMinutesAgo.showTime(locale: 'ar', convertDigits: true)); // ٥ د
print(fiveMinutesAgo.showTime(locale: 'en', convertDigits: false)); // 5 m
```
---

## Notes

- [convertDigits] converts numbers to Arabic digits (٠١٢٣٤٥٦٧٨٩).

- [SmartDay] methods use dynamic labels based on the current date.

- [RelativeTime] handles seconds, minutes, hours, days, and falls back to full date if older than 7 days.