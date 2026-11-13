import 'package:flutter/material.dart';

List<DateTime> getMonthlyHolidays(int year, int month, List<String> holidays) {
  List<DateTime> result = [];
  int daysInMonth = DateUtils.getDaysInMonth(year, month);

  for (int day = 1; day <= daysInMonth; day++) {
    DateTime date = DateTime(year, month, day);
    String dayName = getDayName(
      date.weekday,
    ).toLowerCase(); // 🟢 خليها lowercase
    if (holidays.map((e) => e.toLowerCase()).contains(dayName)) {
      result.add(date);
    }
  }

  return result;
}

String formatDecimalHours(double hours) {
  int h = hours.floor();
  int m = ((hours - h) * 60).round();
  return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}";
}

// نحول Duration إلى "hh:mm"
String formatDuration(Duration d) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final hours = twoDigits(d.inHours);
  final minutes = twoDigits(d.inMinutes.remainder(60));
  return "$hours:$minutes";
}

double calculateHours(DateTime checkIn, DateTime checkOut) {
  final duration = checkOut.difference(checkIn); // فرق الوقت
  return duration.inMinutes / 60.0; // تحويل الدقايق إلى ساعات عشري
}

String getDayName(int weekday) {
  switch (weekday) {
    case DateTime.monday:
      return 'Monday';
    case DateTime.tuesday:
      return 'Tuesday';
    case DateTime.wednesday:
      return 'Wednesday';
    case DateTime.thursday:
      return 'Thursday';
    case DateTime.friday:
      return 'Friday';
    case DateTime.saturday:
      return 'Saturday';
    case DateTime.sunday:
      return 'Sunday';
    default:
      return '';
  }
}

/// 🔢 دالة لحساب عدد الأيام في أي شهر وسنة
int daysInMonth(int year, int month) {
  // لو الشهر ديسمبر، نخلي الشهر التالي يناير والسنة اللي بعدها
  final nextMonth =
      (month == 12) ? DateTime(year + 1, 1, 1) : DateTime(year, month + 1, 1);

  // نطرح يوم واحد من أول يوم في الشهر التالي → نجيب آخر يوم في الشهر الحالي
  final lastDayOfMonth = nextMonth.subtract(const Duration(days: 1));

  return lastDayOfMonth.day;
}