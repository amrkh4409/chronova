import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:chronova/core/data/repositories/v1/record_repository.dart';
import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/services/notifications/local_notifications_service.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/features/timer/data/timer_data.dart';
import 'package:chronova/features/timer/domain/model/timer_model.dart';
import 'package:chronova/features/timer/domain/model/timer_screen_model.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'timer_state.dart';

class TimerCubit extends Cubit<TimerState> {
  TimerCubit() : super(TimerInitial());

  RecordRepository recordRepository = RecordRepository();

  Timer? _ticker;
  OnBoardingData? _settings;

  bool _isRunning = false;
  bool _isPaused = false;

  DateTime? _startTime;
  DateTime? _endTime;
  DateTime? _pausedTime;

  Duration _elapsed = Duration.zero;
  Duration _pausedElapsed = Duration.zero;

  Duration _mainWorkHours = Duration(hours: 8);

  bool _isHoliday = false;

  // timer model
  TimerModel _timerModel = TimerModel(
    isRunning: false,
    isPaused: false,
    startTime: null,
    endTime: null,
    pausedTime: null,

    elapsed: Duration.zero,
    pausedElapsed: Duration.zero,

    mainWorkDuration: Duration.zero,
    hasNotified: false,

    isHoliday: false,
  );

  /// 🕓 تحميل الحالة المخزنة
  Future<void> loadTimer() async {
    // check the storded data
    final save = await TimerData.getTimerData();
    _settings = await LocalStorageService.getOnBoardingData();

    if (_settings != null) {
      _mainWorkHours = Duration(hours: _settings?.workHours ?? 8);
      // _mainWorkHours = Duration(minutes: 5); // TODO for testing
      print("_mainWorkHours: ${_settings?.toJson()}");
    }

    if (save != null) {
      _timerModel = save;

      _isRunning = save.isRunning;
      _isPaused = save.isPaused;

      _startTime = save.startTime;
      _endTime = save.endTime;
      _pausedTime = save.pausedTime;

      _elapsed = save.elapsed;
      _pausedElapsed = save.pausedElapsed;

      _mainWorkHours = save.mainWorkDuration;

      _isHoliday = save.isHoliday;

      if (_isRunning && _startTime != null) {
        // ⚙️ تحديث القيم المحسوبة
        final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
        final fixedDailySalary = await _timerModel.fixedDailySalary;
        final hasExtraTime = _elapsed > _mainWorkHours;
        final extraTime = hasExtraTime
            ? _elapsed - _mainWorkHours
            : Duration.zero;
        emit(
          TimerRunning(
            timerScreenModel: TimerScreenModel(
              timerModel: _timerModel.copyWith(
                mainWorkDuration: _mainWorkHours,
              ),
              totalSalary: totalSalary,
              fixedDailySalary: fixedDailySalary,
              hasExtraTime: hasExtraTime,
              extraTime: extraTime,
            ),
          ),
        );
        _startTicker();
      } else if (_isPaused) {
        // ⚙️ تحديث القيم المحسوبة
        final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
        final fixedDailySalary = await _timerModel.fixedDailySalary;
        final hasExtraTime = _elapsed > _mainWorkHours;
        final extraTime = hasExtraTime
            ? _elapsed - _mainWorkHours
            : Duration.zero;
        emit(
          TimerPaused(
            timerScreenModel: TimerScreenModel(
              timerModel: _timerModel.copyWith(
                mainWorkDuration: _mainWorkHours,
              ),
              totalSalary: totalSalary,
              fixedDailySalary: fixedDailySalary,
              hasExtraTime: hasExtraTime,
              extraTime: extraTime,
            ),
          ),
        );
      } else {
        // ⚙️ تحديث القيم المحسوبة
        final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
        final fixedDailySalary = await _timerModel.fixedDailySalary;
        final hasExtraTime = _elapsed > _mainWorkHours;
        final extraTime = hasExtraTime
            ? _elapsed - _mainWorkHours
            : Duration.zero;
        emit(
          TimerStopped(
            timerScreenModel: TimerScreenModel(
              timerModel: _timerModel.copyWith(
                mainWorkDuration: _mainWorkHours,
              ),
              totalSalary: totalSalary,
              fixedDailySalary: fixedDailySalary,
              hasExtraTime: hasExtraTime,
              extraTime: extraTime,
            ),
          ),
        );
      }
    } else {
      emit(
        TimerStopped(
          timerScreenModel: TimerScreenModel(
            timerModel: _timerModel.copyWith(
              mainWorkDuration: _mainWorkHours,
              elapsed: Duration.zero,
              pausedElapsed: Duration.zero,
              endTime: null,
              isRunning: false,
              isPaused: false,
            ),

            totalSalary: 0,
            fixedDailySalary: 0,
            hasExtraTime: false,
            extraTime: Duration.zero,
          ),
        ),
      );
    }
  }

  /// ▶️ بدء العداد من جديد
  Future<void> startTimer({bool forceStart = false}) async {
    if (_isRunning) return;
    // to get the main work hours per day
    final settings = await LocalStorageService.getOnBoardingData();
    _mainWorkHours = Duration(hours: settings?.workHours ?? 8);

    // reinit the base values
    // Start time is now
    _startTime = DateTime.now();

    // check if this day is holiday
    final period = settings?.period ?? "weekly";
    print(period);

    if (period == "weekly") {
      // check if today is weekend
      final weeklyHolidays = settings?.weeklyHolidays ?? [];
      print(getDayName(_startTime!.weekday));
      if (weeklyHolidays.contains(
        getDayName(_startTime!.weekday).toLowerCase(),
      )) {
        _isHoliday = true;
      } else {
        print(weeklyHolidays);

        _isHoliday = false;
      }
    } else if (period == "monthly") {
      // check if today is holiday day of month
      final monthlyHolidays = settings?.monthlyHolidays ?? [];
      if (monthlyHolidays.contains(
        DateTime(_startTime!.year, _startTime!.month, _startTime!.day),
      )) {
        _isHoliday = true;
      } else {
        _isHoliday = false;
      }
    } else {
      _isHoliday = false;
    }

    if (_isHoliday && !forceStart) {
      emit(HolidayTodayState(isHoliday: true));
      return;
    }

    // 🧩 التحقق إذا كان اليوم مسجل مسبقًا
    final existingRecord = await recordRepository.getRecordByDate(
      DateTime(_startTime!.year, _startTime!.month, _startTime!.day),
    );
    print(existingRecord);
    if (existingRecord != null) {
      emit(RecordAlreadyExists(oldRecord: existingRecord));
      return;
    }

    // sechdule notification for end of work day
    try {
      final lang = LanguageService.languageCode;
      DateTime notificationDate = _startTime!.add(_mainWorkHours);
      await LocalNotificationsService.showDateScheduleNotification(
        title: lang == "ar"
            ? "تم الوصول إلى الهدف اليومي 🎯"
            : "Daily Target Reached 🎯",
        body: lang == "ar"
            ? "رائع! أنجزت وقت العمل المحدد لليوم. يمكنك التوقف أو الاستمرار حسب رغبتك."
            : "Great job! You’ve completed today’s target time. You can stop or continue if you wish.",
        date: notificationDate,
        id: 1,
      );
      // scheduled the Notification for the if the day is end
      await LocalNotificationsService.showDateScheduleNotification(
        id: 2,
        title: lang == "ar" ? "يوم جديد بدأ 🌅" : "A New Day Begins 🌅",
        body: lang == "ar"
            ? "تم الانتقال إلى يوم جديد، جاهز تكمل إنجازك؟ 💪"
            : "A new day has started — ready to keep achieving? 💪",
        date: DateTime(
          _startTime!.year,
          _startTime!.month,
          _startTime!.day,
        ).add(const Duration(days: 1)),
      );

      if (period == "weekly") {
        // check if today is weekend
        DateTime holidayNotificationDate = DateTime(
          _startTime!.year,
          _startTime!.month,
          _startTime!.day,
        ).add(const Duration(days: 1));
        final weeklyHolidays = settings?.weeklyHolidays ?? [];
        print(getDayName(holidayNotificationDate.weekday));
        if (weeklyHolidays.contains(
          getDayName(holidayNotificationDate.weekday).toLowerCase(),
        )) {
          await LocalNotificationsService.showDateScheduleNotification(
            title: lang == "ar" ? "اليوم عطلة 🎉" : "It's a Holiday 🎉",
            body: lang == "ar"
                ? "اليوم يوم عطلة، هل أنت متأكد أنك تريد بدء العمل؟"
                : "Today is a holiday. Are you sure you want to start working?",
            date: holidayNotificationDate,
            id: 3,
          );
        }
      } else if (period == "monthly") {
        DateTime holidayNotificationDate = DateTime(
          _startTime!.year,
          _startTime!.month,
          _startTime!.day,
        ).add(const Duration(days: 1));
        // check if today is holiday day of month
        final monthlyHolidays = settings?.monthlyHolidays ?? [];
        if (monthlyHolidays.contains(holidayNotificationDate)) {
          await LocalNotificationsService.showDateScheduleNotification(
            title: lang == "ar" ? "اليوم عطلة 🎉" : "It's a Holiday 🎉",
            body: lang == "ar"
                ? "اليوم يوم عطلة، هل أنت متأكد أنك تريد بدء العمل؟"
                : "Today is a holiday. Are you sure you want to start working?",
            date: holidayNotificationDate,
            id: 3,
          );
        }
      }

      print("✅ Scheduled end of work day notification");
    } catch (e) {
      print("❌ Error scheduling notification: $e");
    }

    // end time is zero
    _endTime = null;
    // elapsed time is zero
    _elapsed = Duration.zero;
    // paused time is zero
    _pausedTime = null;
    // paused time is zero
    _pausedElapsed = Duration.zero;
    // timer is running
    _isRunning = true;
    // timer is not paused
    _isPaused = false;

    // ⚙️ تحديث القيم المحسوبة
    final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
    final fixedDailySalary = await _timerModel.fixedDailySalary;
    final hasExtraTime = _elapsed > _mainWorkHours;
    final extraTime = hasExtraTime ? _elapsed - _mainWorkHours : Duration.zero;

    // update the model
    _timerModel = _timerModel.copyWith(
      startTime: _startTime!,
      endTime: _endTime,
      elapsed: _elapsed,
      isRunning: _isRunning,
      isPaused: _isPaused,
      mainWorkDuration: _mainWorkHours,
      isHoliday: _isHoliday,
    );

    // save the model in the shered preferences
    await TimerData.saveTimerData(_timerModel);
    // send the state to the UI
    emit(
      TimerRunning(
        timerScreenModel: TimerScreenModel(
          timerModel: _timerModel,
          totalSalary: totalSalary,
          fixedDailySalary: fixedDailySalary,
          hasExtraTime: hasExtraTime,
          extraTime: extraTime,
        ),
      ),
    );
    // start the ticker
    _startTicker();
  }

  /// ⏸️ توقف مؤقت
  Future<void> pauseTimer() async {
    if (!_isRunning || _isPaused) return;

    _isPaused = true;
    _isRunning = false;
    _ticker?.cancel();

    // for calculating the elapsed time when the timer is paused
    _pausedTime = DateTime.now();

    // ⚙️ تحديث القيم المحسوبة
    final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
    final fixedDailySalary = await _timerModel.fixedDailySalary;
    final hasExtraTime = _elapsed > _mainWorkHours;
    final extraTime = hasExtraTime ? _elapsed - _mainWorkHours : Duration.zero;

    // update the model
    _timerModel = _timerModel.copyWith(
      pausedTime: _pausedTime,
      elapsed: _elapsed,
      isRunning: _isRunning,
      isPaused: _isPaused,
    );

    // save the model in the shered preferences
    await TimerData.saveTimerData(_timerModel);
    // send the state to the UI
    emit(
      TimerPaused(
        timerScreenModel: TimerScreenModel(
          timerModel: _timerModel,
          totalSalary: totalSalary,
          fixedDailySalary: fixedDailySalary,
          hasExtraTime: hasExtraTime,
          extraTime: extraTime,
        ),
      ),
    );

    // paused the Notification for end of work day
    try {
      await LocalNotificationsService.cancelNotification(1);
      print("✅ Canceled end of work day notification");
    } catch (e) {
      print("❌ Error canceling notification: $e");
    }
  }

  /// ▶️ استكمال العداد بعد التوقف
  Future<void> resumeTimer() async {
    if (!_isPaused) return;

    _isRunning = true;
    _isPaused = false;

    // for calculating the elapsed time when the timer is resumed
    final now = DateTime.now();
    _pausedElapsed += now.difference(_pausedTime!);

    print("${_pausedElapsed} Paused Elapsed");

    // ⚙️ تحديث القيم المحسوبة
    final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
    final fixedDailySalary = await _timerModel.fixedDailySalary;
    final hasExtraTime = _elapsed > _mainWorkHours;
    final extraTime = hasExtraTime ? _elapsed - _mainWorkHours : Duration.zero;

    // update the model
    _timerModel = _timerModel.copyWith(
      pausedElapsed: _pausedElapsed,
      isRunning: _isRunning,
      isPaused: _isPaused,
    );

    // save the model in the shered preferences
    await TimerData.saveTimerData(_timerModel);

    // sechdule notification for end of work day
    if (!hasExtraTime) {
      try {
        final lang = LanguageService.languageCode;
        final notificationDate = DateTime.now().add(_mainWorkHours - _elapsed);
        await LocalNotificationsService.showDateScheduleNotification(
          id: 1,
          title: lang == "ar"
              ? "تم الوصول إلى الهدف اليومي 🎯"
              : "Daily Target Reached 🎯",
          body: lang == "ar"
              ? "رائع! أنجزت وقت العمل المحدد لليوم. يمكنك التوقف أو الاستمرار حسب رغبتك."
              : "Great job! You’ve completed today’s target time. You can stop or continue if you wish.",
          date: notificationDate,
        );
        print("✅ Scheduled end of work day notification");
      } catch (e) {
        print("❌ Error scheduling notification: $e");
      }
    }
    // start the ticker
    _startTicker();
    // send the state to the UI
    emit(
      TimerRunning(
        timerScreenModel: TimerScreenModel(
          timerModel: _timerModel,
          totalSalary: totalSalary,
          fixedDailySalary: fixedDailySalary,
          hasExtraTime: hasExtraTime,
          extraTime: extraTime,
        ),
      ),
    );
  }

  /// 🛑 إنهاء العداد بالكامل (نهاية اليوم)
  Future<void> stopTimer() async {
    if (!_isRunning && !_isPaused) return;

    _isRunning = false;
    _isPaused = false;
    _ticker?.cancel();

    // for calculating the elapsed time when the timer is stopped
    _endTime = DateTime.now();
    if (_startTime != null && !_isPaused) {
      _elapsed = _endTime!.difference(_startTime!) - _pausedElapsed;
      print(_elapsed);
      _pausedElapsed = Duration.zero;
    }

    // ⚙️ تحديث القيم المحسوبة
    final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
    final fixedDailySalary = await _timerModel.fixedDailySalary;
    final dailySalary = await _timerModel.calculateDailySalary(_elapsed);
    final hasExtraTime = _elapsed > _mainWorkHours;
    final extraTime = hasExtraTime ? _elapsed - _mainWorkHours : Duration.zero;

    // update the model
    _timerModel = _timerModel.copyWith(
      endTime: _endTime,
      elapsed: _elapsed,
      pausedElapsed: _pausedElapsed,
      isRunning: _isRunning,
      isPaused: _isPaused,
    );
    // save the model in the shered preferences
    await TimerData.saveTimerData(_timerModel);
    // send the state to the UI
    emit(
      TimerStopped(
        timerScreenModel: TimerScreenModel(
          timerModel: _timerModel,
          totalSalary: totalSalary,
          fixedDailySalary: fixedDailySalary,
          hasExtraTime: hasExtraTime,
          extraTime: extraTime,
        ),
      ),
    );

    // add record to database
    final record = RecordModel(
      date: DateTime(_startTime!.year, _startTime!.month, _startTime!.day),
      checkIn: _timerModel.startTime!,
      checkOut: _timerModel.endTime!,
      attendanceHours: hasExtraTime
          ? (_timerModel.elapsed - extraTime).inSeconds / 3600.0
          : _timerModel.elapsed.inSeconds / 3600.0,
      extraHours: hasExtraTime ? extraTime.inSeconds / 3600.0 : 0,
      dailySalary: dailySalary,
      totalSalary: totalSalary,
      state: _isHoliday
          ? RecordState.holidayAttendance
          : RecordState.attendance,
    );
    // insert the record and cansel the notification
    try {
      print(totalSalary);
      await LocalNotificationsService.cancelNotification(1);
      await LocalNotificationsService.cancelNotification(2);
      await LocalNotificationsService.cancelNotification(3);
      await recordRepository.insertRecord(record);
      print("✅ Added new record for ${record.date}");
    } catch (e) {
      print("❌ Error adding record: $e");
    }
    // emit(TimerStopped(timerModel: _timerModel));
  }

  /// 🔁 مؤقت يحدث الوقت كل ثانية
  void _startTicker() async {
    _ticker?.cancel();
    // ✅ التحقق إذا كان اليوم الجديد بدأ
    if (_startTime != null) {
      final now = DateTime.now();
      final isNewDay =
          now.day != _startTime!.day ||
          now.month != _startTime!.month ||
          now.year != _startTime!.year;

      if (isNewDay) {
        // 📅 تحديد يوم العمل السابق
        final previousDay = DateTime(
          _startTime!.year,
          _startTime!.month,
          _startTime!.day,
        );

        // ⚙️ تحديث القيم المحسوبة
        double totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
        double dailySalary = await _timerModel.calculateDailySalary(_elapsed);
        bool hasExtraTime = _elapsed > _mainWorkHours;
        Duration extraTime = hasExtraTime
            ? _elapsed - _mainWorkHours
            : Duration.zero;

        // 🕓 تحديد وقت النهاية الفعلي لليوم السابق
        // لو العداد كان موقوف -> نستخدم آخر وقت توقف
        // لو شغال -> نخلي نهاية اليوم هي 23:59:59
        final endTime = _isPaused || !_isRunning
            ? _pausedTime ?? _startTime!
            : DateTime(
                _startTime!.year,
                _startTime!.month,
                _startTime!.day,
                23,
                59,
                59,
              );

        // 🕒 حساب مدة العمل الفعلية لليوم القديم
        final workDuration = endTime.difference(_startTime!) - _pausedElapsed;

        // add record to database
        final record = RecordModel(
          date: DateTime(_startTime!.year, _startTime!.month, _startTime!.day),
          checkIn: _timerModel.startTime!,
          checkOut: _timerModel.endTime!,
          attendanceHours: hasExtraTime
              ? (_timerModel.elapsed - extraTime).inSeconds / 3600.0
              : _timerModel.elapsed.inSeconds / 3600.0,
          extraHours: hasExtraTime ? extraTime.inSeconds / 3600.0 : 0,
          dailySalary: dailySalary,
          totalSalary: totalSalary,
          state: _isHoliday
              ? RecordState.holidayAttendance
              : RecordState.attendance,
        );
        // insert the record and cansel the notification
        try {
          await recordRepository.insertRecord(record);
          print("✅ Added new record for ${record.date}");
        } catch (e) {
          print("❌ Error adding record: $e");
        }

        print(
          "📅 Saved previous day: $previousDay | Start: $_startTime | End: $endTime | Work duration: $workDuration",
        );

        // 🕛 إعادة ضبط المؤقت لليوم الجديد
        _startTime = DateTime(now.year, now.month, now.day, 0, 0, 0);

        _endTime = null;
        _elapsed = Duration.zero;
        _pausedElapsed = Duration.zero;
        _pausedTime = null;

        _isRunning = true;
        _isPaused = false;

        // sechdule notification for end of work day
        try {
          final lang = LanguageService.languageCode;
          final settings = await LocalStorageService.getOnBoardingData();
          final period = settings?.period ?? "weekly";
          DateTime notificationDate = _startTime!.add(_mainWorkHours);
          if (notificationDate.isAfter(DateTime.now())) {
            await LocalNotificationsService.showDateScheduleNotification(
              title: lang == "ar"
                  ? "تم الوصول إلى الهدف اليومي 🎯"
                  : "Daily Target Reached 🎯",
              body: lang == "ar"
                  ? "رائع! أنجزت وقت العمل المحدد لليوم. يمكنك التوقف أو الاستمرار حسب رغبتك."
                  : "Great job! You’ve completed today’s target time. You can stop or continue if you wish.",
              date: notificationDate,
              id: 1,
            );
          }
          // scheduled the Notification for the if the day is end
          await LocalNotificationsService.showDateScheduleNotification(
            id: 2,
            title: lang == "ar" ? "يوم جديد بدأ 🌅" : "A New Day Begins 🌅",
            body: lang == "ar"
                ? "تم الانتقال إلى يوم جديد، جاهز تكمل إنجازك؟ 💪"
                : "A new day has started — ready to keep achieving? 💪",
            date: DateTime(
              _startTime!.year,
              _startTime!.month,
              _startTime!.day,
            ).add(const Duration(days: 1)),
          );

          if (period == "weekly") {
            // check if today is weekend
            DateTime holidayNotificationDate = DateTime(
              _startTime!.year,
              _startTime!.month,
              _startTime!.day,
            ).add(const Duration(days: 1));
            final weeklyHolidays = settings?.weeklyHolidays ?? [];
            print(getDayName(holidayNotificationDate.weekday));
            if (weeklyHolidays.contains(
              getDayName(holidayNotificationDate.weekday).toLowerCase(),
            )) {
              await LocalNotificationsService.showDateScheduleNotification(
                title: lang == "ar" ? "اليوم عطلة 🎉" : "It's a Holiday 🎉",
                body: lang == "ar"
                    ? "اليوم يوم عطلة، هل أنت متأكد أنك تريد بدء العمل؟"
                    : "Today is a holiday. Are you sure you want to start working?",
                date: holidayNotificationDate,
                id: 3,
              );
            }
          } else if (period == "monthly") {
            DateTime holidayNotificationDate = DateTime(
              _startTime!.year,
              _startTime!.month,
              _startTime!.day,
            ).add(const Duration(days: 1));
            // check if today is holiday day of month
            final monthlyHolidays = settings?.monthlyHolidays ?? [];
            if (monthlyHolidays.contains(holidayNotificationDate)) {
              await LocalNotificationsService.showDateScheduleNotification(
                title: lang == "ar" ? "اليوم عطلة 🎉" : "It's a Holiday 🎉",
                body: lang == "ar"
                    ? "اليوم يوم عطلة، هل أنت متأكد أنك تريد بدء العمل؟"
                    : "Today is a holiday. Are you sure you want to start working?",
                date: holidayNotificationDate,
                id: 3,
              );
            }
          }

          print("✅ Scheduled end of work day notification");
        } catch (e) {
          print("❌ Error scheduling notification: $e");
        }

        _timerModel = _timerModel.copyWith(
          startTime: _startTime!,
          endTime: _endTime,
          elapsed: _elapsed,
          pausedElapsed: _pausedElapsed,
          pausedTime: _pausedTime,
          isRunning: _isRunning,
          isPaused: _isPaused,
        );

        // ⚙️ تحديث القيم المحسوبة
        totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
        final fixedDailySalary = await _timerModel.fixedDailySalary;
        hasExtraTime = _elapsed > _mainWorkHours;
        extraTime = hasExtraTime ? _elapsed - _mainWorkHours : Duration.zero;

        // 🧠 حفظ الحالة الجديدة
        await TimerData.saveTimerData(_timerModel);

        emit(
          TimerRunning(
            timerScreenModel: TimerScreenModel(
              timerModel: _timerModel,
              totalSalary: totalSalary,
              fixedDailySalary: fixedDailySalary,
              hasExtraTime: hasExtraTime,
              extraTime: extraTime,
            ),
          ),
        );
      }
    }

    _ticker = Timer.periodic(const Duration(seconds: 1), (_) async {
      if (!_isRunning || _startTime == null) return;

      // calculate the elapsed time
      final now = DateTime.now();
      _elapsed = now.difference(_startTime!) - _pausedElapsed;
      // if (_elapsed.isNegative) _elapsed = Duration.zero;

      // ⚙️ تحديث القيم المحسوبة
      final totalSalary = await _timerModel.calculateTotalSalary(_elapsed);
      final fixedDailySalary = await _timerModel.fixedDailySalary;
      final hasExtraTime = _elapsed > _mainWorkHours;
      final extraTime = hasExtraTime
          ? _elapsed - _mainWorkHours
          : Duration.zero;

      // 🧠 تحديث الـ model
      _timerModel = _timerModel.copyWith(
        elapsed: _elapsed,
        isRunning: _isRunning,
        isPaused: _isPaused,
        startTime: _startTime!,
        pausedElapsed: _pausedElapsed,

        mainWorkDuration: _mainWorkHours,
      );

      // send the state to the UI every second
      emit(
        TimerRunning(
          timerScreenModel: TimerScreenModel(
            timerModel: _timerModel,
            totalSalary: totalSalary,
            fixedDailySalary: fixedDailySalary,
            hasExtraTime: hasExtraTime,
            extraTime: extraTime,
          ),
        ),
      );

      // update the elapsed time every minute
      if (_elapsed.inSeconds % 60 == 0) {
        // save the model in the shered preferences
        await TimerData.saveTimerData(_timerModel);
      }
    });
  }

  Future<void> replaceOldRecord(RecordModel oldRecord) async {
    await recordRepository.deleteRecordByDate(oldRecord.date);
    print("✅ Replaced old record for ${oldRecord.date}");
    startTimer(forceStart: true);
    // emit(TimerRecordReplacedSuccessfully());
  }

  Future<void> clearTimerData() async {
    _ticker?.cancel();
    _isRunning = false;
    _isPaused = false;

    _startTime = null;
    _endTime = null;
    _pausedTime = null;

    _elapsed = Duration.zero;
    _pausedElapsed = Duration.zero;

    _isHoliday = false;

    _timerModel = TimerModel(
      isRunning: false,
      isPaused: false,
      startTime: null,
      endTime: null,
      pausedTime: null,
      elapsed: Duration.zero,
      pausedElapsed: Duration.zero,
      mainWorkDuration: _mainWorkHours,
      hasNotified: false,
      isHoliday: false,
    );

    await TimerData.clearTimerData();
    emit(
      TimerStopped(
        timerScreenModel: TimerScreenModel(
          timerModel: _timerModel,
          totalSalary: 0,
          fixedDailySalary: 0,
          hasExtraTime: false,
          extraTime: Duration.zero,
        ),
      ),
    );
  }

  Future<String> getCurrencySymbol() async {
    final settings = await LocalStorageService.getOnBoardingData();
    return settings?.currency ?? "EGP";
  }

  @override
  Future<void> close() {
    _ticker?.cancel();
    return super.close();
  }
}
