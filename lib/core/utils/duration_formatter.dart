class DurationFormatter {
  static String formatDays(int days) {
    if (days <= 0) return '0 days';

    final years = days ~/ 365;
    final remainingDaysAfterYears = days % 365;
    final months = remainingDaysAfterYears ~/ 30;
    final remainingDays = remainingDaysAfterYears % 30;

    final List<String> parts = [];

    if (years > 0) {
      parts.add('$years ${years == 1 ? 'year' : 'years'}');
    }

    if (months > 0) {
      parts.add('$months ${months == 1 ? 'month' : 'months'}');
    }

    if (remainingDays > 0 && years == 0) {  // Only show days if less than a year
      parts.add('$remainingDays ${remainingDays == 1 ? 'day' : 'days'}');
    }

    return parts.join(', ');
  }
}