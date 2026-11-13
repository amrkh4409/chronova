enum RecordState {
  attendance, // حضور
  holidayAttendance, // حضور في عطلة
  absent,     // غياب
  leave,      // إجازة
}

class RecordModel {
  final int? id;
  final DateTime checkIn;
  final DateTime checkOut;
  final DateTime date;
  final double attendanceHours;
  final double extraHours;
  final double dailySalary;
  final double totalSalary;
  final RecordState state;

  RecordModel({
    this.id,
    required this.checkIn,
    required this.checkOut,
    required this.date,
    required this.attendanceHours,
    required this.extraHours,
    required this.dailySalary,
    required this.totalSalary,
    required this.state,
  });

  /// ✅ تحويل إلى Map (لل SQLite أو Supabase أو أي DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'checkIn': checkIn.toIso8601String(),
      'checkOut': checkOut.toIso8601String(),
      'date': date.toIso8601String(),
      'attendanceHours': attendanceHours,
      'extraHours': extraHours,
      'dailySalary': dailySalary,
      'totalSalary': totalSalary,
      'state': state.name, // نخزنها كنص (attendance / absent / leave)
    };
  }

  /// ✅ إنشاء من Map
  factory RecordModel.fromMap(Map<String, dynamic> map) {
    return RecordModel(
      id: map['id'],
      checkIn: DateTime.parse(map['checkIn']),
      checkOut: DateTime.parse(map['checkOut']),
      date: DateTime.parse(map['date']),
      attendanceHours: (map['attendanceHours'] ?? 0).toDouble(),
      extraHours: (map['extraHours'] ?? 0).toDouble(),
      dailySalary: (map['dailySalary'] ?? 0).toDouble(),
      totalSalary: (map['totalSalary'] ?? 0).toDouble(),
      state: _parseState(map['state']),
    );
  }

  /// 🧠 تحويل النص إلى enum بأمان
  static RecordState _parseState(String? value) {
    switch (value) {
      case 'absent':
        return RecordState.absent;
      case 'leave':
        return RecordState.leave;
      case 'holidayAttendance':
        return RecordState.holidayAttendance;
      case 'attendance':
      default:
        return RecordState.attendance;
    }
  }
}
