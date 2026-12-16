/// Calendar-day arithmetic that is safe across daylight-saving changes.
///
/// `Duration(days: 1)` is 24 hours, but a local calendar day can be 23 or 25
/// hours long. Subtracting durations from local midnight, or taking
/// `difference(...).inDays` between local dates, is off by one around DST
/// switches. These helpers work on calendar fields instead.
library;

/// Local midnight of the calendar day [t] falls on.
DateTime dateOnly(DateTime t) {
  final l = t.toLocal();
  return DateTime(l.year, l.month, l.day);
}

/// The calendar day [n] days after [day] (negative [n] goes back), at local
/// midnight.
DateTime addDays(DateTime day, int n) {
  final l = day.toLocal();
  return DateTime(l.year, l.month, l.day + n);
}

/// Whole calendar days from [from] to [to], by their local dates.
int daysBetween(DateTime from, DateTime to) {
  final a = from.toLocal(), b = to.toLocal();
  return DateTime.utc(b.year, b.month, b.day).difference(DateTime.utc(a.year, a.month, a.day)).inDays;
}
