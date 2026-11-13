import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';

class TimerModel {
  final bool isRunning; // check the timer is running
  final bool isPaused; // check the timer is paused

  final DateTime? startTime; // record the start time
  final DateTime? endTime; // record the end time

  final DateTime? pausedTime; // record the paused time

  final Duration elapsed; // the time passed
  final Duration pausedElapsed; // the paused time passed

  final Duration mainWorkDuration; // the main work duration

  final bool isHoliday; // check if today is holiday

  final bool hasNotified; // check if notified

  const TimerModel({
    required this.isRunning,
    required this.isPaused,

    this.startTime,
    this.endTime,

    this.pausedTime,

    this.elapsed = Duration.zero,
    this.pausedElapsed = Duration.zero,

    required this.mainWorkDuration,
    
    this.isHoliday = false,

    this.hasNotified = false,
  });

  // 🧩 من JSON
  factory TimerModel.fromJson(Map<String, dynamic> json) {
    return TimerModel(
      isRunning: json['isRunning'] ?? false,
      isPaused: json['isPaused'] ?? false,
      startTime: json['startTime'] != null
          ? DateTime.parse(json['startTime'])
          : null,
      endTime: json['endTime'] != null ? DateTime.parse(json['endTime']) : null,

      pausedTime: json['pausedTime'] != null
          ? DateTime.parse(json['pausedTime'])
          : null,

      elapsed: Duration(seconds: json['elapsed'] ?? 0),
      pausedElapsed: Duration(seconds: json['pausedElapsed'] ?? 0),

      mainWorkDuration: Duration(seconds: json['mainWorkDuration'] ?? 0),
      hasNotified: json['hasNotified'] ?? false,
      isHoliday: json['isHoliday'] ?? false,
    );
  }

  // 🔁 إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'isRunning': isRunning,
      'isPaused': isPaused,

      'startTime': startTime?.toIso8601String(),
      'endTime': endTime?.toIso8601String(),

      'pausedTime': pausedTime?.toIso8601String(),

      'elapsed': elapsed.inSeconds,
      'pausedElapsed': pausedElapsed.inSeconds,

      'mainWorkDuration': mainWorkDuration.inSeconds,
      'hasNotified': hasNotified,
      'isHoliday': isHoliday,
    };
  }

  // ✏️ copyWith للتعديل السهل
  TimerModel copyWith({
    bool? isRunning,
    bool? isPaused,

    DateTime? startTime,
    DateTime? endTime,

    DateTime? pausedTime,

    Duration? elapsed,
    Duration? pausedElapsed,

    Duration? mainWorkDuration,
    bool? hasNotified,
    bool? isHoliday,
  }) {
    return TimerModel(
      isRunning: isRunning ?? this.isRunning,
      isPaused: isPaused ?? this.isPaused,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,

      pausedTime: pausedTime ?? this.pausedTime,

      elapsed: elapsed ?? this.elapsed,
      pausedElapsed: pausedElapsed ?? this.pausedElapsed,

      mainWorkDuration: mainWorkDuration ?? this.mainWorkDuration,
      hasNotified: hasNotified ?? this.hasNotified,

      isHoliday: isHoliday ?? this.isHoliday,
    );
  }

  Future<double> get fixedDailySalary async {
    OnBoardingData? onBoardingData =
        await LocalStorageService.getOnBoardingData();

    if (onBoardingData == null || onBoardingData.salary == null) {
      return 0.0;
    }

    final dailySalary =
        onBoardingData.mainSalaryPerHour! * (mainWorkDuration.inSeconds / 3600);
    return dailySalary;
  }

  Future<Duration> get extarTime {
    final mainWorkSeconds = mainWorkDuration.inSeconds;
    final extraSeconds = elapsed.inSeconds - mainWorkSeconds;

    if (extraSeconds <= 0) {
      return Future.value(Duration.zero);
    }

    return Future.value(Duration(seconds: extraSeconds));
  }

  Future<double> get liveDailySalary async {
    OnBoardingData? onBoardingData =
        await LocalStorageService.getOnBoardingData();

    if (onBoardingData == null || onBoardingData.mainSalaryPerHour == null) {
      return 0.0;
    }

    final dailySalary =
        onBoardingData.mainSalaryPerHour! * (elapsed.inSeconds / 3600);
    return dailySalary;
  }

  Future<double> get extraTimeSalary async {
    OnBoardingData? onBoardingData =
        await LocalStorageService.getOnBoardingData();

    if (onBoardingData == null ||
        onBoardingData.extraTimeSalaryPerHour == null) {
      return 0.0;
    }

    final mainWorkSeconds = mainWorkDuration.inSeconds;
    final extraSeconds = elapsed.inSeconds - mainWorkSeconds;

    if (extraSeconds <= 0) {
      return 0.0;
    }

    final extraSalary =
        (onBoardingData.extraTimeSalaryPerHour! *
            onBoardingData.mainSalaryPerHour!) *
        (extraSeconds / 3600);
    return extraSalary;
  }

  Future<double> get totalSalary {
    return liveDailySalary.then((liveSalary) async {
      final extraSalary = await extraTimeSalary;
      return liveSalary + extraSalary;
    });
  }

  Future<bool> get hasExtraTime async {
    final mainWorkSeconds = mainWorkDuration.inSeconds;
    return elapsed.inSeconds > mainWorkSeconds;
  }

Future<double> calculateDailySalary(Duration elapsed) async {
  final onBoardingData = await LocalStorageService.getOnBoardingData();
  if (onBoardingData == null || onBoardingData.mainSalaryPerHour == null) {
    return 0.0;
  }
  
  final mainWorkHours = mainWorkDuration.inSeconds / 3600;
  final elapsedHours = elapsed.inSeconds / 3600;

  final baseHourly = onBoardingData.mainSalaryPerHour!;

  if (elapsedHours <= mainWorkHours) {
    return baseHourly * elapsedHours;
  }
  return baseHourly * mainWorkHours;
}
  Future<double> calculateTotalSalary(Duration elapsed) async {
    final onBoardingData = await LocalStorageService.getOnBoardingData();

    if (onBoardingData == null || onBoardingData.mainSalaryPerHour == null) {
      return 0.0;
    }

    final baseHourly = onBoardingData.mainSalaryPerHour!;
    final extraRate =
        onBoardingData.extraTimeSalaryPerHour ??
        1.0; // لو المستخدم محددش نسبة إضافي، تبقى 1

    final mainWorkHours = mainWorkDuration.inSeconds / 3600;
    final elapsedHours = elapsed.inSeconds / 3600;

    double totalSalary = 0.0;

    if (elapsedHours <= mainWorkHours) {
      // 🕒 لسه في الساعات الأساسية
      totalSalary = baseHourly * elapsedHours;
    } else {
      // ✅ خلّص الساعات الأساسية وبدأ في الإضافي
      final extraHours = elapsedHours - mainWorkHours;

      final baseSalary = baseHourly * mainWorkHours;
      final extraSalary = baseHourly * extraHours * extraRate;

      totalSalary = baseSalary + extraSalary;
    }

    return totalSalary;
  }
}
