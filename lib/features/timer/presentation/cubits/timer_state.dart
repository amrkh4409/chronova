part of 'timer_cubit.dart';

@immutable
sealed class TimerState {}

final class TimerInitial extends TimerState {}

final class TimerRunning extends TimerState {
  final TimerScreenModel timerScreenModel;
  TimerRunning({required this.timerScreenModel});
}

class TimerPaused extends TimerState {
  final TimerScreenModel timerScreenModel;
  TimerPaused({required this.timerScreenModel});
}

final class TimerStopped extends TimerState {
  final TimerScreenModel timerScreenModel;
  TimerStopped({required this.timerScreenModel});
}
final class RecordAlreadyExists extends TimerState {
  final RecordModel oldRecord;
  RecordAlreadyExists({required this.oldRecord});
}

final class HolidayTodayState extends TimerState {
  final bool isHoliday;
  HolidayTodayState({required this.isHoliday});
}
