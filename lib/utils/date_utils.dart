class DateUtilsCustom {
  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }
}