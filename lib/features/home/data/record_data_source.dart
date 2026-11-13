import 'package:chronova/core/data/repositories/v1/record_repository.dart';
import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';

class RecordDataSource {
  final RecordRepository db;

  RecordDataSource(this.db);

  /// ✅ داتا وهمية مؤقتة
  Future<List<RecordModel>> getFakeRecords() async {
    return [
      RecordModel(
        id: 1,
        checkIn: DateTime(2025, 10, 10, 8, 30),
        checkOut: DateTime(2025, 10, 10, 16, 0),
        date: DateTime(2025, 10, 10),
        attendanceHours: 7.5,
        extraHours: 1.5,
        dailySalary: 200,
        totalSalary: 230,
        state: RecordState.attendance,
      ),
      RecordModel(
        id: 2,
        checkIn: DateTime(2025, 10, 11, 9, 0),
        checkOut: DateTime(2025, 10, 11, 17, 0),
        date: DateTime(2025, 10, 11),
        attendanceHours: 8,
        extraHours: 0,
        dailySalary: 200,
        totalSalary: 200,
        state: RecordState.attendance,
      ),
      RecordModel(
        id: 3,
        checkIn: DateTime(2025, 10, 12, 8, 0),
        checkOut: DateTime(2025, 10, 12, 19, 0),
        date: DateTime(2025, 10, 12),
        attendanceHours: 11,
        extraHours: 1,
        dailySalary: 200,
        totalSalary: 220,
        state: RecordState.attendance,
      ),
      RecordModel(
        id: 4,
        checkIn: DateTime(2025, 10, 13, 8, 30),
        checkOut: DateTime(2025, 10, 13, 20, 0),
        date: DateTime(2025, 10, 13),
        attendanceHours: 10.30,
        extraHours: 2.20,
        dailySalary: 200,
        totalSalary: 240,
        state: RecordState.attendance,
      ),
      RecordModel(
        id: 5,
        checkIn: DateTime(2025, 10, 14, 0, 0),
        checkOut: DateTime(2025, 10, 14, 0, 0),
        date: DateTime(2025, 10, 14),
        attendanceHours: 0,
        extraHours: 0,
        dailySalary: 0,
        totalSalary: 0,
        state: RecordState.leave,
      ),
      RecordModel(
        id: 6,
        checkIn: DateTime(2025, 10, 15, 0, 0),
        checkOut: DateTime(2025, 10, 15, 0, 0),
        date: DateTime(2025, 10, 15),
        attendanceHours: 0,
        extraHours: 0,
        dailySalary: 0,
        totalSalary: 0,
        state: RecordState.absent,
      ),
      RecordModel(
        id: 7,
        checkIn: DateTime(2025, 10, 16, 0, 0),
        checkOut: DateTime(2025, 10, 16, 0, 0),
        date: DateTime(2025, 10, 16),
        attendanceHours: 0,
        extraHours: 0,
        dailySalary: 0,
        totalSalary: 0,
        state: RecordState.leave,
      ),
      RecordModel(
        id: 8,
        checkIn: DateTime(2025, 10, 17, 0, 0),
        checkOut: DateTime(2025, 10, 17, 0, 0),
        date: DateTime(2025, 10, 17),
        attendanceHours: 0,
        extraHours: 0,
        dailySalary: 0,
        totalSalary: 0,
        state: RecordState.absent,
      ),
      RecordModel(
        id: 9,
        checkIn: DateTime(2025, 10, 18, 0, 0),
        checkOut: DateTime(2025, 10, 18, 0, 0),
        date: DateTime(2025, 10, 18),
        attendanceHours: 0,
        extraHours: 0,
        dailySalary: 0,
        totalSalary: 0,
        state: RecordState.absent,
      ),
    ];
  }

  /// ✅ جلب سجلات الأسبوع الحالي
  Future<List<RecordModel>> getCurrentWeekRecords() async {
    final allRecords = await db.getAllRecords();
    // final allRecords = await getFakeRecords();

    // نجيب يوم بداية الأسبوع من SharedPreferences
    final OnBoardingData? settings =
        await LocalStorageService.getOnBoardingData();
    final weekStartDay = settings?.weekBeginningDayOptions ?? "sunday";
    final now = DateTime.now();

    final currentWeekStart = _getWeekStart(
      DateTime(now.year, now.month, now.day),
      weekStartDay,
    );
    final currentWeekEnd = currentWeekStart.add(const Duration(days: 6));

    print("currentWeekStart: $currentWeekStart");
    print("currentWeekEnd: $currentWeekEnd");
    print("allRecords: ${allRecords.map((e) => e.date)}");

    return allRecords.where((record) {
      return record.date.isAfter(
            currentWeekStart.subtract(const Duration(days: 1)),
          ) &&
          record.date.isBefore(currentWeekStart.add(const Duration(days: 7)));
    }).toList();
  }

  /// ✅ جلب سجلات الشهر الحالي
  Future<List<RecordModel>> getCurrentMonthRecords() async {
    final allRecords = await db.getAllRecords();
    // final allRecords = await getFakeRecords();

    final now = DateTime.now();

    return allRecords
        .where(
          (record) =>
              record.date.month == now.month && record.date.year == now.year,
        )
        .toList();
  }

  /// 🧩 دالة لحساب بداية الأسبوع حسب اليوم المختار
  DateTime _getWeekStart(DateTime now, String startDay) {
    final Map<String, int> days = {
      'monday': DateTime.monday,
      'tuesday': DateTime.tuesday,
      'wednesday': DateTime.wednesday,
      'thursday': DateTime.thursday,
      'friday': DateTime.friday,
      'saturday': DateTime.saturday,
      'sunday': DateTime.sunday,
    };

    final startWeekday = days[startDay.toLowerCase()] ?? DateTime.sunday;
    int diff = now.weekday - startWeekday;
    if (diff < 0) diff += 7; // لتصحيح الفرق لو كان بالسالب

    final start = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: diff));
    return start;
  }


  // int _dayToInt(String day) {
  //   switch (day.toLowerCase()) {
  //     case 'monday':
  //       return 1;
  //     case 'tuesday':
  //       return 2;
  //     case 'wednesday':
  //       return 3;
  //     case 'thursday':
  //       return 4;
  //     case 'friday':
  //       return 5;
  //     case 'saturday':
  //       return 6;
  //     case 'sunday':
  //       return 7;
  //     default:
  //       return 7;
  //   }
  // }
}
