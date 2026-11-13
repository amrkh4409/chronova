import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/services/v1/database/app_database.dart';

class HistoryRepository {
  final db = AppDatabase.instance;

  Future<List<RecordModel>> getAllRecords() async {
    final database = await db.database;
    final result = await database.query('records', orderBy: "date ASC");
    return result.map((e) => RecordModel.fromMap(e)).toList();
  }

  // delete by month
  Future<void> deleteRecordByMonth(int month, int year) async {
    final database = await db.database;
    await database.delete(
      'records',
      where: 'month = ? AND year = ?',
      whereArgs: [month, year],
    );
  }

  // delete records by list of ids
  Future<void> deleteRecords(List<int> ids) async {
    final database = await db.database;

    if (ids.isEmpty) return; // ✅ تأمين في حالة القائمة فاضية

    // 🧩 نولّد placeholders بعدد العناصر
    final placeholders = List.filled(ids.length, '?').join(',');

    await database.delete(
      'records',
      where: 'id IN ($placeholders)',
      whereArgs: ids,
    );
  }

  Future<int> insertRecord(RecordModel record) async {
    final database = await db.database;
    return await database.insert('records', record.toMap());
  }
}
