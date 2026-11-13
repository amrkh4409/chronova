import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/core/themes/components/show_custom_diolog.dart';
import 'package:chronova/features/timer/domain/model/timer_screen_model.dart';
import 'package:chronova/features/timer/presentation/components/timer_painter.dart';
import 'package:chronova/features/timer/presentation/components/semi_circle_progress.dart';
import 'package:chronova/features/timer/presentation/components/time_with_icon.dart';
import 'package:chronova/features/timer/presentation/cubits/timer_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:chronova/core/widgets/banner_ad_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  String _currency = "EGP";
  double _fixedDailySalary = 0.0;

  @override
  void initState() {
    super.initState();
    _loadCurrency();
  }

  Future<void> _loadCurrency() async {
    final settings = await LocalStorageService.getOnBoardingData();
    final currency = settings?.currency;
    final workHours = settings?.workHours;
    setState(() {
      _currency = currency ?? "EGP";
      _fixedDailySalary =
          settings!.mainSalaryPerHour! *
          (Duration(hours: workHours!).inSeconds / 3600);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
      ),
      child: SafeArea(
        child: BlocListener<TimerCubit, TimerState>(
          listener: (context, state) async {
            if (state is RecordAlreadyExists) {
              final shouldReplace = await showCustomDialog<bool>(
                context,
                title: S
                    .of(context)
                    .timer_screen_record_already_exist_dialog_title,
                message: S
                    .of(context)
                    .timer_screen_record_already_exist_dialog_content,
                imagePath: "assets/images/target.png",
                imageOpacity: 0.7,
                lightColor: AppColors.orange,
        
                actions: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all<Color>(
                            Theme.of(context).colorScheme.surface,
                          ),
                        ),
                        child: Text(
                          S.of(context).cancel,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color:
                                    Theme.brightnessOf(context) == Brightness.dark
                                    ? Colors.white.withValues(alpha: 0.7)
                                    : null,
                              ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all<Color>(
                            AppColors.orange,
                          ),
                          overlayColor: WidgetStateProperty.all<Color>(
                            AppColors.orange,
                          ),
                        ),
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(
                          S.of(context).replace,
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              );
        
              if (shouldReplace == true) {
                context.read<TimerCubit>().replaceOldRecord(state.oldRecord);
              } else {
                context.read<TimerCubit>().clearTimerData();
              }
            } else if (state is HolidayTodayState) {
              if (state.isHoliday == true) {
                final startAnyway = await showCustomDialog<bool>(
                  context,
                  title: S
                      .of(context)
                      .timer_screen_record_its_holiday_dialog_title,
                  message: S
                      .of(context)
                      .timer_screen_record_its_holiday_dialog_content,
                  imagePath: "assets/images/holiday1.png",
                  imageOpacity: 0.9,
                  lightColor: Colors.indigoAccent,
        
                  actions: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context, false),
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all<Color>(
                              Theme.of(context).colorScheme.surface,
                            ),
                            overlayColor: WidgetStateProperty.all<Color>(
                              Colors.indigoAccent.withValues(alpha: .1),
                            ),
                          ),
                          child: Text(
                            S.of(context).cancel,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color:
                                      Theme.brightnessOf(context) ==
                                          Brightness.dark
                                      ? Colors.white.withValues(alpha: 0.7)
                                      : null,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all<Color>(
                              Colors.indigoAccent,
                            ),
                          ),
                          onPressed: () => Navigator.pop(context, true),
                          child: Text(
                            S.of(context).start_anyway,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
        
                if (startAnyway == true) {
                  // 🔄 لو وافق يبدأ العداد عادي
                  context.read<TimerCubit>().startTimer(forceStart: true);
                } else {
                  // ❌ لو لأ يمسح بيانات العداد
                  context.read<TimerCubit>().clearTimerData();
                }
              }
            }
          },
          child: BlocBuilder<TimerCubit, TimerState>(
            builder: (context, state) {
              final cubit = context.read<TimerCubit>();
        
              Duration elapsed = Duration.zero;
              bool isRunning;
              bool isPaused;
        
              String buttonText = '';
              VoidCallback? onPressed;
              TimerScreenModel? timerScreenModel;
        
              if (state is TimerRunning) {
                elapsed = state.timerScreenModel.timerModel.elapsed;
                isRunning = state.timerScreenModel.timerModel.isRunning;
                isPaused = state.timerScreenModel.timerModel.isPaused;
                timerScreenModel = state.timerScreenModel;
              } else if (state is TimerPaused) {
                elapsed = state.timerScreenModel.timerModel.elapsed;
                isRunning = state.timerScreenModel.timerModel.isRunning;
                isPaused = state.timerScreenModel.timerModel.isPaused;
                timerScreenModel = state.timerScreenModel;
              } else if (state is TimerStopped) {
                elapsed = state.timerScreenModel.timerModel.elapsed;
                isRunning = state.timerScreenModel.timerModel.isRunning;
                isPaused = state.timerScreenModel.timerModel.isPaused;
                timerScreenModel = state.timerScreenModel;
              } else {
                isRunning = false;
                isPaused = true;
                timerScreenModel = null;
              }
        
              final mainWork =
                  timerScreenModel?.timerModel.mainWorkDuration ?? Duration.zero;
        
              final progress = mainWork.inSeconds > 0
                  ? (elapsed.inSeconds / mainWork.inSeconds).clamp(0.0, 1.0)
                  : 0.0;
        
              if (!isRunning && !isPaused) {
                // ⏺️ لسه العداد ما بدأش
                buttonText = S.of(context).timer_screen_check_in_button;
                onPressed = () => cubit.startTimer();
              } else if (isRunning && !isPaused) {
                // ⏸️ شغال دلوقتي
                buttonText = S.of(context).timer_screen_pause_button;
                onPressed = () => cubit.pauseTimer();
              } else if (!isRunning && isPaused) {
                // ▶️ متوقف مؤقتًا
                buttonText = S.of(context).timer_screen_resume_button;
                onPressed = () => cubit.resumeTimer();
              }
        
              return CustomPaint(
                painter: TimerPainter(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const BannerAdWidget(),
                        SizedBox(height: 80),
                        Center(
                          child: SemiCircleProgress(
                            time: elapsed,
                            progress: progress,
                            targetTime: mainWork,
                          ),
                        ),
                        SizedBox(height: 120),
          
                        Padding(
                          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    DateFormat.EEEE(
                                      Localizations.localeOf(
                                        context,
                                      ).toLanguageTag(),
                                    ).format(DateTime.now()),
                                    style: Theme.of(context).textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                  Text(
                                    DateFormat.yMMMMd(
                                      Localizations.localeOf(
                                        context,
                                      ).toLanguageTag(),
                                    ).format(DateTime.now()),
                                    style: Theme.of(context).textTheme.labelSmall
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                        ),
                                  ),
                                ],
                              ),
          
                              SizedBox(height: 15),
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                spacing: 10, // المسافة الأفقية بين العناصر
                                runSpacing: 20, // المسافة الرأسية لما ينزلوا تحت
                                runAlignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  IntrinsicWidth(
                                    child: TimeWithIcon(
                                      label: S
                                          .of(context)
                                          .timer_screen_timer_check_in_label,
                                      time:
                                          timerScreenModel?.timerModel.startTime ??
                                          Duration.zero,
                                    ),
                                  ),
                                  IntrinsicWidth(
                                    child: TimeWithIcon(
                                      label: S
                                          .of(context)
                                          .timer_screen_timer_check_out_label,
                                      time: state is TimerStopped
                                          ? timerScreenModel?.timerModel.endTime
                                          : Duration.zero,
                                    ),
                                  ),
                                  IntrinsicWidth(
                                    child: TimeWithIcon(
                                      label: S
                                          .of(context)
                                          .timer_screen_timer_extra_time_label,
                                      time:
                                          timerScreenModel?.extraTime ??
                                          Duration.zero,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30),
                        // money
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 20,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.surface,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Row(
                                    children: [
                                      Text(
                                        // timerScreenModel?.fixedDailySalary!
                                        //         .toStringAsFixed(0) ??
                                        _fixedDailySalary.toStringAsFixed(2),
          
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 40,
                                              height: .8,
                                            ),
                                      ),
                                      SizedBox(width: 5),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "/ $_currency",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                  color: Theme.of(
                                                    context,
                                                  ).colorScheme.primary,
                                                ),
                                          ),
                                          Text(
                                            S.of(context).timer_screen_fixed_salary,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
          
                            SizedBox(
                              height: 50,
                              child: VerticalDivider(
                                indent: 0,
                                endIndent: 0,
                                thickness: 1,
                                color: Theme.of(context).colorScheme.surface,
                                width: 15, // مساحة الفاصل الجانبية
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 20,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.surface,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Row(
                                    children: [
                                      Text(
                                        timerScreenModel?.totalSalary!
                                                .toStringAsFixed(2) ??
                                            "0",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 40,
                                              height: .8,
                                            ),
                                      ),
                                      SizedBox(width: 5),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "/ $_currency",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                  color: Theme.of(
                                                    context,
                                                  ).colorScheme.primary,
                                                ),
                                          ),
                                          Text(
                                            S.of(context).timer_screen_total_salary,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                        // buttons controls
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 54,
                                child: ElevatedButton(
                                  onPressed: onPressed,
          
                                  style: Theme.of(context).elevatedButtonTheme.style
                                      ?.copyWith(
                                        backgroundColor: WidgetStateProperty.all(
                                          !isRunning && !isPaused
                                              ? Theme.of(context)
                                                    .colorScheme
                                                    .primary // حضور العمل
                                              : (isRunning && !isPaused)
                                              ? AppColors.orange.withValues(
                                                  alpha: 0.1,
                                                ) // توقف مؤقت
                                              : Theme.of(context)
                                                    .colorScheme
                                                    .onPrimary, // متابعة العمل
                                        ),
                                        foregroundColor: WidgetStateProperty.all(
                                          !isRunning && !isPaused
                                              ? Colors
                                                    .white // حضور
                                              : (isRunning && !isPaused)
                                              ? AppColors.orange
                                              : Theme.of(context)
                                                    .colorScheme
                                                    .primary, // متابعة العمل
                                        ),
                                        textStyle: WidgetStateProperty.all(
                                          Theme.of(context).textTheme.labelMedium,
                                        ),
                                      ),
          
                                  child: Text(buttonText),
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: SizedBox(
                                height: 54,
                                child: Opacity(
                                  opacity: isRunning ? 1 : 0.5,
                                  child: ElevatedButton(
                                    onPressed: !isRunning
                                        ? null
                                        : () async {
                                            await cubit.stopTimer();
                                            // ScaffoldMessenger.of(context).showSnackBar(
                                            //   const SnackBar(
                                            //     content: Text("تم إنهاء العمل ✅"),
                                            //   ),
                                            // );
                                          },
                                    style: Theme.of(context)
                                        .elevatedButtonTheme
                                        .style
                                        ?.copyWith(
                                          backgroundColor: WidgetStateProperty.all(
                                            Theme.of(context).colorScheme.error,
                                          ),
                                          foregroundColor: WidgetStateProperty.all(
                                            Colors.white,
                                          ),
                                          textStyle: WidgetStateProperty.all(
                                            Theme.of(context).textTheme.labelMedium,
                                          ),
                                        ),
          
                                    child: Text(
                                      S.of(context).timer_screen_check_out_button,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const BannerAdWidget(),

                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
