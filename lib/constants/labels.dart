class Labels {
  static String todayLabel([String locale = 'ar']) =>
      locale == 'ar' ? 'اليوم' : 'Today';

  static String tomorrowLabel([String locale = 'ar']) =>
      locale == 'ar' ? 'غدًا' : 'Tomorrow';

  static String yesterdayLabel([String locale = 'ar']) =>
      locale == 'ar' ? 'أمس' : 'Yesterday';
}
