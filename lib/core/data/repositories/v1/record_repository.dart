import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/services/v1/database/app_database.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';

class RecordRepository {
  final db = AppDatabase.instance;

  Future<int> insertRecord(RecordModel record) async {
    final database = await db.database;
    return await database.insert('records', record.toMap());
  }

  Future<List<RecordModel>> getAllRecords() async {
    final database = await db.database;
    final result = await database.query('records', orderBy: "date DESC");
    return result.map((e) => RecordModel.fromMap(e)).toList();
  }

  Future<RecordModel?> getRecordByDate(DateTime date) async {
    final database = await db.database;
    final result = await database.query(
      'records',
      where: 'date = ?',
      whereArgs: [date.toIso8601String()],
    );

    if (result.isNotEmpty) {
      return RecordModel.fromMap(result.first);
    } else {
      return null;
    }
  }

  /// 🔹 إحضار سجلات الأسبوع الحالي بناءً على يوم البداية في الإعدادات
  Future<List<RecordModel>> getWeeklyRecords() async {
    final database = await db.database;

    // 1️⃣ هات بيانات الإعدادات من SharedPreferences
    final OnBoardingData? settings =
        await LocalStorageService.getOnBoardingData();
    final String startDay = settings?.weekBeginningDayOptions ?? "sunday";

    // 2️⃣ احسب بداية الأسبوع الحالي
    final DateTime now = DateTime.now();
    final DateTime startOfWeek = _getStartOfWeek(now, startDay);
    final DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));

    // 3️⃣ هات السجلات من قاعدة البيانات
    final result = await database.query(
      'records',
      where: 'date BETWEEN ? AND ?',
      whereArgs: [startOfWeek.toIso8601String(), endOfWeek.toIso8601String()],
    );

    // 4️⃣ حولها لـ RecordModel
    return result.map((e) => RecordModel.fromMap(e)).toList();
  }

  /// 🔹 حساب بداية الأسبوع بناءً على اليوم المختار
  DateTime _getStartOfWeek(DateTime date, String startDay) {
    // نحول اليوم اللي المستخدم اختاره إلى رقم (0 = الأحد ... 6 = السبت)
    final Map<String, int> dayMap = {
      'sunday': DateTime.sunday,
      'monday': DateTime.monday,
      'tuesday': DateTime.tuesday,
      'wednesday': DateTime.wednesday,
      'thursday': DateTime.thursday,
      'friday': DateTime.friday,
      'saturday': DateTime.saturday,
    };

    int selectedStartDay = dayMap[startDay.toLowerCase()] ?? DateTime.sunday;

    // الفارق بين اليوم الحالي وبداية الأسبوع
    int difference = date.weekday - selectedStartDay;
    if (difference < 0) difference += 7; // لو الأسبوع بدأ من بعد اليوم الحالي

    return DateTime(date.year, date.month, date.day - difference);
  }

  Future<List<RecordModel>> getMonthlyRecords(int month, int year) async {
    final database = await db.database;
    final result = await database.query(
      'records',
      where: "strftime('%m', date) = ? AND strftime('%Y', date) = ?",
      whereArgs: [month.toString().padLeft(2, '0'), year.toString()],
    );
    return result.map((e) => RecordModel.fromMap(e)).toList();
  }

  Future<int> updateRecord(RecordModel record) async {
    final database = await db.database;
    return await database.update(
      'records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<int> deleteRecord(int id) async {
    final database = await db.database;
    return await database.delete('records', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteRecordByDate(DateTime date) async {
    final database = await db.database;
    return await database
        .delete('records', where: 'date = ?', whereArgs: [date.toIso8601String()]);
  }
}
