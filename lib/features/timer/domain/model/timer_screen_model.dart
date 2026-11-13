import 'package:chronova/features/timer/domain/model/timer_model.dart';

class TimerScreenModel {
  final TimerModel timerModel;
  final double? fixedDailySalary;
  final bool? hasExtraTime;
  final Duration? extraTime;
  final double? totalSalary;

  TimerScreenModel({
    required this.timerModel,
    this.fixedDailySalary,
    this.hasExtraTime,
    this.totalSalary,
    this.extraTime,
  });
}
