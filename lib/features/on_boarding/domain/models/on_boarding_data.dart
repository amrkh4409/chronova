class OnBoardingData {
  final int? workHours;
  final String? period;
  final String? weekBeginningDayOptions;
  final int? holidays;
  final List<String>? weeklyHolidays; // ['Friday', 'Saturday']
  final List<String>? monthlyHolidaysDaysNames; // ['Friday', 'Saturday']
  final List<DateTime>? monthlyHolidays; // [2025-10-03, 2025-10-10, ...]
  final double? salary; // main salary per month or week
  final double? mainSalaryPerHour;
  final double? extraTimeSalaryPerHour;
  final int? lastScheduledMonth; 
  final String? currency;

  OnBoardingData({
    this.workHours,
    this.period,
    this.weekBeginningDayOptions,
    this.holidays,
    this.weeklyHolidays,
    this.monthlyHolidaysDaysNames,
    this.monthlyHolidays,
    this.salary,
    this.mainSalaryPerHour,
    this.extraTimeSalaryPerHour,
    this.lastScheduledMonth,
    this.currency,
  });

  /// ✅ نسخ وتعديل أي قيمة
  OnBoardingData copyWith({
    int? workHours,
    String? period,
    String? weekBeginningDayOptions,
    int? holidays,
    List<String>? weeklyHolidays, // ['Friday', 'Saturday']
    List<String>? monthlyHolidaysDaysNames, // ['Friday', 'Saturday']
    List<DateTime>? monthlyHolidays, // [2025-10-03, 2025-10-10, ...]
    double? salary,
    double? mainSalaryPerHour,
    double? extraTimeSalaryPerHour,
    int? lastScheduledMonth,
    String? currency,
  }) {
    return OnBoardingData(
      workHours: workHours ?? this.workHours,
      period: period ?? this.period,
      weekBeginningDayOptions:
          weekBeginningDayOptions ?? this.weekBeginningDayOptions,
      holidays: holidays ?? this.holidays,
      weeklyHolidays: weeklyHolidays ?? this.weeklyHolidays,
      monthlyHolidaysDaysNames:
          monthlyHolidaysDaysNames ?? this.monthlyHolidaysDaysNames,
      monthlyHolidays: monthlyHolidays ?? this.monthlyHolidays,
      salary: salary ?? this.salary,
      mainSalaryPerHour: mainSalaryPerHour ?? this.mainSalaryPerHour,
      extraTimeSalaryPerHour:
          extraTimeSalaryPerHour ?? this.extraTimeSalaryPerHour,
      lastScheduledMonth: lastScheduledMonth ?? this.lastScheduledMonth,
      currency: currency ?? this.currency,
    );
  }

  /// ✅ تحويل إلى JSON للتخزين أو النقل
  Map<String, dynamic> toJson() => {
    "workHours": workHours,
    "period": period,
    "weekBeginningDayOptions": weekBeginningDayOptions,
    "holidays": holidays,
    "weeklyHolidays": weeklyHolidays?.map((e) => e).toList(),
    "monthlyHolidaysDaysNames": monthlyHolidaysDaysNames
        ?.map((e) => e)
        .toList(),
    "monthlyHolidays": monthlyHolidays?.map((e) => e.toString()).toList(),
    "salary": salary,
    "mainSalaryPerHour": mainSalaryPerHour,
    "extraTimeSalaryPerHour": extraTimeSalaryPerHour,
    "lastScheduledMonth": lastScheduledMonth,
    "currency": currency,
  };

  /// ✅ التحويل من JSON إلى Object
  factory OnBoardingData.fromJson(Map<String, dynamic> json) {
    return OnBoardingData(
      workHours: json["workHours"],
      period: json["period"],
      weekBeginningDayOptions: json["weekBeginningDayOptions"],
      holidays: (json["holidays"] as num?)?.toInt(),
      weeklyHolidays: (json["weeklyHolidays"] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      monthlyHolidaysDaysNames:
          (json["monthlyHolidaysDaysNames"] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
      monthlyHolidays: (json["monthlyHolidays"] as List<dynamic>?)
          ?.map((e) => DateTime.parse(e as String))
          .toList(),
      salary: (json["salary"] as num?)?.toDouble(),
      mainSalaryPerHour: (json["mainSalaryPerHour"] as num?)?.toDouble(),
      extraTimeSalaryPerHour: (json["extraTimeSalaryPerHour"] as num?)
          ?.toDouble(),
      lastScheduledMonth: (json["lastScheduledMonth"] as num?)?.toInt(),
      currency: json["currency"],
    );
  }

  /// ✅ التحقق إن البيانات مكتملة
  bool get isComplete =>
      workHours != null &&
      period != null &&
      weekBeginningDayOptions != null &&
      weeklyHolidays != null &&
      monthlyHolidaysDaysNames != null &&
      monthlyHolidays != null &&
      mainSalaryPerHour != null &&
      currency != null;
}
