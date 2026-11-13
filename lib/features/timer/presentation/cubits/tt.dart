// import 'dart:async';
// import 'package:bloc/bloc.dart';
// import 'package:chronova/core/services/v1/local_storage_service.dart';
// import 'package:chronova/features/timer/data/timer_data.dart';
// import 'package:chronova/features/timer/domain/model/timer_model.dart';
// import 'package:chronova/features/timer/presentation/cubits/timer_cubit.dart';
// import 'package:meta/meta.dart';

// // part 'timer_state.dart';

// class TimerCubit extends Cubit<TimerState> {
//   TimerCubit() : super(TimerInitial());

//   Timer? _ticker;
//   Duration _elapsed = Duration.zero;
//   Duration _pausedElapsed = Duration.zero;
//   DateTime? _startTime;
//   DateTime? _endTime;

//   bool _isRunning = false;
//   bool _isPaused = false;
//   Duration _mainWorkHours = Duration(hours: 8);

//   TimerModel _timerModel = TimerModel(
//     startTime: null,
//     endTime: null,
//     elapsed: Duration.zero,
//     isRunning: false,
//     isPaused: false,
//     mainWorkDuration: Duration(hours: 8),
//   );

//   /// 🕓 تحميل الحالة المخزنة
//   Future<void> loadTimer() async {
//     final saved = await TimerData.getTimerData();
//     if (saved != null) {
//       _timerModel = saved;
//       _elapsed = saved.elapsed;
//       _startTime = saved.startTime;
//       _endTime = saved.endTime;
//       _isRunning = saved.isRunning;
//       _isPaused = saved.isPaused;
//       _mainWorkHours = saved.mainWorkDuration;

//       if (_isRunning && _startTime != null) {
//         emit(
//           TimerRunning(
//             elapsed: _elapsed,
//             startTime: _startTime!,
//             mainWorkhours: _mainWorkHours,
//             isPaused: _isPaused,
//             isRunning: _isRunning,
//           ),
//         );
//         _startTicker();
//       } else if (_isPaused) {
//         emit(
//           TimerPaused(
//             elapsed: _elapsed,
//             isRunning: _isRunning,
//             isPaused: _isPaused,
//           ),
//         );
//       } else {
//         emit(
//           TimerStopped(
//             elapsed: _elapsed,
//             isRunning: _isRunning,
//             isPaused: _isPaused,
//           ),
//         );
//       }
//     } else {
//       emit(
//         TimerStopped(elapsed: Duration.zero, isRunning: false, isPaused: false),
//       );
//     }
//   }

//   /// ▶️ بدء العداد من جديد
//   Future<void> startTimer() async {
//     if (_isRunning) return;

//     final onBoardingData = await LocalStorageService.getOnBoardingData();
//     _mainWorkHours = Duration(hours: onBoardingData?.workHours ?? 8);

//     _startTime = DateTime.now();
//     _elapsed = Duration.zero;
//     _pausedElapsed = Duration.zero;
//     _isRunning = true;
//     _isPaused = false;

//     _timerModel = _timerModel.copyWith(
//       startTime: _startTime!,
//       elapsed: _elapsed,
//       isRunning: _isRunning,
//       isPaused: _isPaused,
//       mainWorkDuration: _mainWorkHours,
//     );

//     await TimerData.saveTimerData(_timerModel);
//     _startTicker();

//     emit(
//       TimerRunning(
//         elapsed: _elapsed,
//         mainWorkhours: _mainWorkHours,
//         startTime: _startTime!,
//         isPaused: _isPaused,
//         isRunning: _isRunning,
//       ),
//     );
//   }

//   /// ⏸️ توقف مؤقت
//   Future<void> pauseTimer() async {
//     if (!_isRunning || _isPaused) return;

//     _isPaused = true;
//     _isRunning = false;
//     _ticker?.cancel();

//     // نحسب الوقت الفعلي قبل التوقف
//     _pausedElapsed = _elapsed + DateTime.now().difference(_startTime!);
//     _elapsed = _pausedElapsed;

//     _timerModel = _timerModel.copyWith(
//       elapsed: _pausedElapsed,
//       isRunning: _isRunning,
//       isPaused: _isPaused,
//     );

//     await TimerData.saveTimerData(_timerModel);

//     emit(
//       TimerPaused(
//         elapsed: _pausedElapsed,
//         isRunning: _isRunning,
//         isPaused: _isPaused,
//       ),
//     );
//   }

//   /// ▶️ استكمال العداد بعد التوقف
//   Future<void> resumeTimer() async {
//     if (!_isPaused) return;

//     _isRunning = true;
//     _isPaused = false;
//     _startTime = DateTime.now();

//     _timerModel = _timerModel.copyWith(
//       startTime: _startTime!,
//       isRunning: _isRunning,
//       isPaused: _isPaused,
//     );

//     await TimerData.saveTimerData(_timerModel);
//     _startTicker();

//     emit(
//       TimerRunning(
//         elapsed: _elapsed,
//         mainWorkhours: _mainWorkHours,
//         startTime: _startTime!,
//         isPaused: _isPaused,
//         isRunning: _isRunning,
//       ),
//     );
//   }

//   /// 🛑 إنهاء العداد بالكامل (نهاية اليوم)
//   Future<void> stopTimer() async {
//     if (!_isRunning && !_isPaused) return;

//     _isRunning = false;
//     _isPaused = false;
//     _ticker?.cancel();

//     final now = DateTime.now();
//     if (_startTime != null && !_isPaused) {
//       _elapsed += now.difference(_startTime!);
//     }

//     _timerModel = _timerModel.copyWith(
//       endTime: now,
//       elapsed: _elapsed,
//       isRunning: _isRunning,
//       isPaused: _isPaused,
//     );

//     await TimerData.saveTimerData(_timerModel);

//     emit(
//       TimerStopped(
//         elapsed: _elapsed,
//         isRunning: _isRunning,
//         isPaused: _isPaused,
//       ),
//     );
//   }

//   /// 🔁 مؤقت يحدث الوقت كل ثانية
//   void _startTicker() {
//     _ticker?.cancel();
//     _ticker = Timer.periodic(const Duration(seconds: 1), (_) async {
//       if (!_isRunning || _startTime == null) return;

//       final now = DateTime.now();
//       final totalElapsed = _elapsed + now.difference(_startTime!);

//       emit(
//         TimerRunning(
//           elapsed: totalElapsed,
//           mainWorkhours: _mainWorkHours,
//           startTime: _startTime!,
//           isPaused: _isPaused,
//           isRunning: _isRunning,
//         ),
//       );

//       // ⏱️ نحفظ كل دقيقة
//       if (totalElapsed.inSeconds % 60 == 0) {
//         _timerModel = _timerModel.copyWith(
//           startTime: _startTime!,
//           elapsed: totalElapsed,
//           isRunning: _isRunning,
//           isPaused: _isPaused,
//         );
//         await TimerData.saveTimerData(_timerModel);
//       }

//       // 🔔 إشعار لو الوقت وصل الحد المطلوب
//       if (totalElapsed >= _timerModel.mainWorkDuration) {
//         // TODO: send notification
//       }
//     });
//   }

//   @override
//   Future<void> close() {
//     _ticker?.cancel();
//     return super.close();
//   }
// }
