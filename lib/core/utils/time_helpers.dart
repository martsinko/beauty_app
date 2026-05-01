DateTime parseTime(String hhmm, DateTime date) {
  final parts = hhmm.split(':');
  return DateTime(
    date.year,
    date.month,
    date.day,
    int.parse(parts[0]),
    int.parse(parts[1]),
  );
}

String padTwo(int n) => n.toString().padLeft(2, '0');

String formatTime(DateTime dt) => '${padTwo(dt.hour)}:${padTwo(dt.minute)}';

String formatDate(DateTime dt) =>
    '${dt.year}-${padTwo(dt.month)}-${padTwo(dt.day)}';

bool isSameDay(DateTime dt, DateTime date) =>
    dt.year == date.year && dt.month == date.month && dt.day == date.day;
