class CalcMoneyModel {
  final double mainSalary; // الراتب الأساسي (أسبوعي أو شهري)
  final int workHoursPerDay; // عدد ساعات العمل في اليوم
  final int workDays; // عدد أيام العمل في الأسبوع أو الشهر
  final int holidays; // عدد أيام الإجازة
  final double? extraHourRate; // معدل الأجر في الساعة الإضافية
  final bool isMonthly; // true لو الراتب شهري، false لو أسبوعي

  CalcMoneyModel({
    required this.mainSalary,
    required this.workHoursPerDay,
    required this.workDays,
    required this.holidays,
    this.extraHourRate,
    this.isMonthly = false,
  });

  /// ✅ عدد الأيام الفعلية بعد خصم الإجازات
  int get actualWorkDays => workDays - holidays;

  /// ✅ عدد الساعات الفعلية في الفترة
  int get totalWorkHours => actualWorkDays * workHoursPerDay;

  /// ✅ أجر اليوم الواحد بعد خصم الإجازات
  double get dailySalary => mainSalary / workDays;

  /// ✅ الأجر اليومي الفعلي (بعد خصم الإجازات)
  double get actualDailySalary => mainSalary / actualWorkDays;

  /// ✅ أجر الساعة
  double get hourlySalary => mainSalary / totalWorkHours;

  /// ✅ أجر الوقت الإضافي (لو محدد)
  double get extraTimeSalary => extraHourRate != null
      ? hourlySalary * extraHourRate!
      : hourlySalary * 1.25;

  /// ✅ تحويل البيانات إلى JSON (للتخزين أو العرض)
  Map<String, dynamic> toJson() => {
    "mainSalary": mainSalary,
    "workHoursPerDay": workHoursPerDay,
    "workDays": workDays,
    "holidays": holidays,
    "extraHourRate": extraHourRate,
    "isMonthly": isMonthly,
    "dailySalary": dailySalary,
    "hourlySalary": hourlySalary,
    "extraTimeSalary": extraTimeSalary,
  };
}
