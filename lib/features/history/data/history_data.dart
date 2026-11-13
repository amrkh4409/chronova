import 'dart:math';

import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/history/domain/repos/history_repository.dart';
import 'package:chronova/features/history/domain/model/work_summary.dart';

class HistoryData {
  final HistoryRepository db;

  HistoryData(this.db);



 /// ✅ داتا وهمية مؤقتة
List<RecordModel> generateRandomRecords() {
final records = [
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 100, date: DateTime(2025, 10, 1), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),

  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 101, date: DateTime(2025, 10, 2), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 102, date: DateTime(2025, 10, 3), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 103, date: DateTime(2025, 10, 4), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),

  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 104, date: DateTime(2025, 10, 5), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 105, date: DateTime(2025, 10, 6), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 106, date: DateTime(2025, 10, 7), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),

  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 107, date: DateTime(2025, 10, 8), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 108, date: DateTime(2025, 10, 9), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),

  // الأسبوع الأول - أكتوبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 1, date: DateTime(2025, 10, 10), attendanceHours: 8, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 2, date: DateTime(2025, 10, 11), attendanceHours: 7.5, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 3, date: DateTime(2025, 10, 12), attendanceHours: 9, extraHours: 1.5, dailySalary: 200, totalSalary: 222.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 4, date: DateTime(2025, 10, 13), attendanceHours: 8.5, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 5, date: DateTime(2025, 10, 14), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 6, date: DateTime(2025, 10, 15), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 7, date: DateTime(2025, 10, 16), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),

  // الأسبوع الثاني - أكتوبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 8, date: DateTime(2025, 10, 17), attendanceHours: 8, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 9, date: DateTime(2025, 10, 18), attendanceHours: 9, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 10, date: DateTime(2025, 10, 19), attendanceHours: 7, extraHours: 0, dailySalary: 200, totalSalary: 200, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 11, date: DateTime(2025, 10, 20), attendanceHours: 8.5, extraHours: 1.5, dailySalary: 200, totalSalary: 222.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 12, date: DateTime(2025, 10, 21), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 13, date: DateTime(2025, 10, 22), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 14, date: DateTime(2025, 10, 23), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),

  // الأسبوع الثالث - أكتوبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 15, date: DateTime(2025, 10, 24), attendanceHours: 8, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 16, date: DateTime(2025, 10, 25), attendanceHours: 8, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 17, date: DateTime(2025, 10, 26), attendanceHours: 9.5, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 18, date: DateTime(2025, 10, 27), attendanceHours: 7, extraHours: 0, dailySalary: 200, totalSalary: 200, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 19, date: DateTime(2025, 10, 28), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 20, date: DateTime(2025, 10, 29), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 21, date: DateTime(2025, 10, 30), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),

  // الأسبوع الأول - نوفمبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 22, date: DateTime(2025, 11, 1), attendanceHours: 8, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 23, date: DateTime(2025, 11, 2), attendanceHours: 9, extraHours: 1.5, dailySalary: 200, totalSalary: 222.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 24, date: DateTime(2025, 11, 3), attendanceHours: 8.5, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 25, date: DateTime(2025, 11, 4), attendanceHours: 7, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 26, date: DateTime(2025, 11, 5), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 27, date: DateTime(2025, 11, 6), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 28, date: DateTime(2025, 11, 7), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),

  // الأسبوع الثاني - نوفمبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 29, date: DateTime(2025, 11, 8), attendanceHours: 9, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 30, date: DateTime(2025, 11, 9), attendanceHours: 8, extraHours: 1.5, dailySalary: 200, totalSalary: 222.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 31, date: DateTime(2025, 11, 10), attendanceHours: 8.5, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 32, date: DateTime(2025, 11, 11), attendanceHours: 7.5, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 33, date: DateTime(2025, 11, 12), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 34, date: DateTime(2025, 11, 13), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 35, date: DateTime(2025, 11, 14), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  // الأسبوع الثاني - نوفمبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 49, date: DateTime(2025, 11, 15), attendanceHours: 9, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 40, date: DateTime(2025, 11, 16), attendanceHours: 8, extraHours: 1.5, dailySalary: 200, totalSalary: 222.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 41, date: DateTime(2025, 11, 17), attendanceHours: 8.5, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 42, date: DateTime(2025, 11, 18), attendanceHours: 7.5, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 43, date: DateTime(2025, 11, 19), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 44, date: DateTime(2025, 11, 20), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 45, date: DateTime(2025, 11, 21), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  // الأسبوع الثاني - نوفمبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 59, date: DateTime(2025, 11, 22), attendanceHours: 9, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 50, date: DateTime(2025, 11, 23), attendanceHours: 8, extraHours: 1.5, dailySalary: 200, totalSalary: 222.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 51, date: DateTime(2025, 11, 24), attendanceHours: 8.5, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 52, date: DateTime(2025, 11, 25), attendanceHours: 7.5, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 53, date: DateTime(2025, 11, 26), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 54, date: DateTime(2025, 11, 27), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 55, date: DateTime(2025, 11, 28), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  // الأسبوع الثاني - نوفمبر
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 69, date: DateTime(2025, 11, 29), attendanceHours: 9, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 60, date: DateTime(2025, 11, 30), attendanceHours: 8, extraHours: 1.5, dailySalary: 200, totalSalary: 222.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 61, date: DateTime(2025, 12, 1), attendanceHours: 8.5, extraHours: 1, dailySalary: 200, totalSalary: 215, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 62, date: DateTime(2025, 12, 2), attendanceHours: 7.5, extraHours: 0.5, dailySalary: 200, totalSalary: 207.5, state: RecordState.attendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 63, date: DateTime(2025, 12, 3), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 64, date: DateTime(2025, 12, 4), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.absent),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 65, date: DateTime(2025, 12, 5), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.holidayAttendance),
  RecordModel(checkIn: DateTime.now(),checkOut: DateTime.now() ,id: 66, date: DateTime(2025, 12, 6), attendanceHours: 0, extraHours: 0, dailySalary: 0, totalSalary: 0, state: RecordState.leave),



];


  return records;
}

/// 🗓️ تقسيم السجلات حسب الأسابيع داخل كل شهر
Future<Map<DateTime, WorkSummary>> getAllWeeksRecords() async {
  final allRecords = await db.getAllRecords();
  // final allRecords =  generateRandomRecords();
  if (allRecords.isEmpty) return {};

  final settings = await LocalStorageService.getOnBoardingData();
  final weekStartDay = settings?.weekBeginningDayOptions ?? "sunday";

  final Map<DateTime, WorkSummary> weeklyGroups = {};
  final Map<int, int> monthWeekCounter = {}; // 🔢 لتتبع رقم الأسبوع لكل شهر

  for (var record in allRecords) {
    final startOfWeek = _getWeekStart(record.date, weekStartDay);
    final monthKey = record.date.month;

    // لو الشهر لسه ما بدأش نحسب أسابيعه، نبدأ من الأسبوع رقم 1
    monthWeekCounter.putIfAbsent(monthKey, () => 0);

    // لو بداية الأسبوع ضمن نفس الشهر، نزود رقم الأسبوع
    if (startOfWeek.month == monthKey &&
        !weeklyGroups.containsKey(startOfWeek)) {
      monthWeekCounter[monthKey] = monthWeekCounter[monthKey]! + 1;
    }

    final weekNumber = monthWeekCounter[monthKey]!;

    weeklyGroups.putIfAbsent(
      startOfWeek,
      () => WorkSummary(weekNumber: weekNumber, records: []),
    );

    weeklyGroups[startOfWeek]!.records.add(record);
  }

  // 🧮 نحسب الإجماليات لكل أسبوع
  weeklyGroups.forEach((_, summary) => summary.calculateSummary());

  return weeklyGroups;
}

  /// 📅 تقسيم السجلات حسب الشهور
  Future<Map<DateTime, WorkSummary>> getAllMonthsRecords() async {
    final allRecords = await db.getAllRecords();
    // final allRecords =  generateRandomRecords();
    if (allRecords.isEmpty) return {};

    final Map<DateTime, WorkSummary> monthlyGroups = {};

    for (var record in allRecords) {
      // 🔹 نحدد أول يوم في الشهر من تاريخ السجل
      final startOfMonth = DateTime(record.date.year, record.date.month, 1);

      monthlyGroups.putIfAbsent(startOfMonth, () => WorkSummary(records: []));
      monthlyGroups[startOfMonth]!.records.add(record);
    }

    // 🧮 نحسب الإجماليات لكل شهر
    monthlyGroups.forEach((_, summary) => summary.calculateSummary());

    return monthlyGroups;
  }

  // delete record by month
  Future<void> deleteRecordsByList(List<int> ids) async {
    try {
      await db.deleteRecords(ids);
    } catch (e) {
      print("❌ Error deleting records: $e");
    }
  }




  Future<void> fillMissingDaysWithAbsence() async {
    final allRecords = await db.getAllRecords();
    if (allRecords.isEmpty) return;

    final settings = await LocalStorageService.getOnBoardingData();
    final holidays = settings?.period == "monthly"
        ? settings?.monthlyHolidaysDaysNames
        : settings?.weeklyHolidays;

    // 🔹 نرتب السجلات حسب التاريخ (الأحدث أولًا)
    allRecords.sort((a, b) => b.date.compareTo(a.date));
    final lastDate = allRecords.first.date;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

  // لو آخر يوم متسجل هو أمس أو بعده خلاص مفيش حاجة تتسجل
  if (!lastDate.isBefore(today.subtract(const Duration(days: 1)))) return;

    // 🔹 نبدأ من اليوم اللي بعد آخر تاريخ متسجل
    DateTime currentDate = lastDate.add(const Duration(days: 1));

    while (currentDate.isBefore(today)) {
      // 🔸 نحول اسم اليوم الحالي (monday, tuesday, ...) علشان نقارنه مع holidays
      final dayName = _getDayName(currentDate.weekday);

      // ✅ نضيف سجل غياب
      final newRecord = RecordModel(
        date: currentDate,
        checkIn: currentDate,
        checkOut: currentDate,
        attendanceHours: 0,
        extraHours: 0,
        dailySalary: 0,
        totalSalary: 0,
        state: holidays!.map((d) => d.toLowerCase()).contains(dayName) ? RecordState.leave : RecordState.absent,
      );

      await db.insertRecord(newRecord);
      currentDate = currentDate.add(const Duration(days: 1));
    }

    print(
      "✅ تم تسجيل الأيام الغائبة (باستثناء الإجازات) من $lastDate إلى $today",
    );
  }

  /// 🗓️ تحويل رقم اليوم إلى الاسم الإنجليزي (لتطابق القيم في الـ list)
  String _getDayName(int weekday) {
    switch (weekday) {
      case DateTime.monday:
        return "monday";
      case DateTime.tuesday:
        return "tuesday";
      case DateTime.wednesday:
        return "wednesday";
      case DateTime.thursday:
        return "thursday";
      case DateTime.friday:
        return "friday";
      case DateTime.saturday:
        return "saturday";
      case DateTime.sunday:
        return "sunday";
      default:
        return "";
    }
  }



  DateTime _getWeekStart(DateTime date, String startDayName) {
    final weekDays = {
      'monday': DateTime.monday,
      'tuesday': DateTime.tuesday,
      'wednesday': DateTime.wednesday,
      'thursday': DateTime.thursday,
      'friday': DateTime.friday,
      'saturday': DateTime.saturday,
      'sunday': DateTime.sunday,
    };

    int startDay = weekDays[startDayName.toLowerCase()] ?? DateTime.sunday;
    int diff = (date.weekday - startDay) % 7;
    if (diff < 0) diff += 7;
    return date.subtract(Duration(days: diff));
  }
}
