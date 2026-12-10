import 'package:intl/intl.dart';

/// Date and time formats used across the professional workspace, matching
/// the canvas ("Thu 10 Dec, 6:30 pm", "6 Dec 2026").
abstract final class ProFormat {
  static String _ampm(String s) =>
      s.replaceAll('AM', 'am').replaceAll('PM', 'pm');

  /// 6 Dec 2026
  static String date(DateTime d) => DateFormat('d MMM yyyy').format(d);

  /// 6 Dec
  static String short(DateTime d) => DateFormat('d MMM').format(d);

  /// 6:30 pm
  static String time(DateTime d) => _ampm(DateFormat('h:mm a').format(d));

  /// Thu 10 Dec, 6:30 pm
  static String dayTime(DateTime d) =>
      _ampm(DateFormat("EEE d MMM, h:mm a").format(d));

  /// Thursday 10 December
  static String longDay(DateTime d) => DateFormat('EEEE d MMMM').format(d);

  /// Thu 10 Dec
  static String day(DateTime d) => DateFormat('EEE d MMM').format(d);

  /// November 2026
  static String monthYear(DateTime d) => DateFormat('MMMM yyyy').format(d);

  /// 6:30 to 7:20 pm
  static String range(DateTime a, DateTime b) {
    final sameHalf = (a.hour < 12) == (b.hour < 12);
    final left = sameHalf ? DateFormat('h:mm').format(a) : time(a);
    return '$left to ${time(b)}';
  }

  /// Minutes past midnight → 9:30 am
  static String minutes(int m) => time(DateTime(2026, 1, 1, m ~/ 60, m % 60));

  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// "Today", "Yesterday", "3 days ago", else "28 Nov".
  static String relative(DateTime d, DateTime now) {
    final days = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(d.year, d.month, d.day)).inDays;
    if (days == 0) return 'Today, ${time(d)}';
    if (days == 1) return 'Yesterday';
    if (days > 1 && days < 7) return '$days days ago';
    if (days == -1) return 'Tomorrow, ${time(d)}';
    return short(d);
  }

  /// "In 20 min", "In 3 days", "Now".
  static String until(DateTime d, DateTime now) {
    final diff = d.difference(now);
    if (diff.inMinutes <= 0) return 'Now';
    if (diff.inMinutes < 60) return 'In ${diff.inMinutes} min';
    if (diff.inHours < 24 && sameDay(d, now)) return 'In ${diff.inHours} h';
    final days = DateTime(
      d.year,
      d.month,
      d.day,
    ).difference(DateTime(now.year, now.month, now.day)).inDays;
    if (days == 1) return 'Tomorrow';
    return 'In $days days';
  }

  static String inr(int v) =>
      '₹${NumberFormat.decimalPattern('en_IN').format(v)}';
}
