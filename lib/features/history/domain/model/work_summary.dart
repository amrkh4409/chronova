// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chronova/core/domain/model/record_model.dart';

class WorkSummary {
  final List<RecordModel> records;

  WorkSummary({
    required this.records,
    this.weekNumber,
  });

  final int? weekNumber;
  double totalHours = 0;
  double totalSalary = 0;
  int attendedDays = 0;
  int absentDays = 0;
  int leaveDays = 0;

  /// 🧮 حساب الإجماليات
  void calculateSummary() {
    totalHours = 0;
    totalSalary = 0;
    attendedDays = 0;
    absentDays = 0;
    leaveDays = 0;

    for (final r in records) {
      totalHours += r.attendanceHours + r.extraHours;
      totalSalary += r.totalSalary;

      switch (r.state) {
        case RecordState.attendance:
        case RecordState.holidayAttendance:
          attendedDays++;
          break;
        case RecordState.absent:
          absentDays++;
          break;
        case RecordState.leave:
          leaveDays++;
          break;
      }
    }
  }
}
