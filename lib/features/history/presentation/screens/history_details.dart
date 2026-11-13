// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/themes/components/animated_list_children.dart';
import 'package:chronova/core/themes/components/show_custom_diolog.dart';
import 'package:chronova/features/history/presentation/components/custom_history_details_app_bar.dart';
import 'package:chronova/features/history/presentation/components/pdf_exporter.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/history/domain/model/work_summary.dart';
import 'package:chronova/features/history/presentation/components/history_rich_text.dart';
import 'package:chronova/features/home/domain/model/record_card_data.dart';
import 'package:chronova/features/home/presentation/components/custom_app_bar.dart';
import 'package:chronova/features/home/presentation/components/record_card.dart';
import 'package:chronova/core/services/admob/admob_service.dart';

class CustomCalendar extends StatefulWidget {
  final WorkSummary workSummary;
  final DateTime? dateKey;
  const CustomCalendar({super.key, required this.workSummary, this.dateKey});

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  OnBoardingData? settings;
  String currency = "";
  final lang = LanguageService.languageCode;
  void loadSettings() async {
    settings = await LocalStorageService.getOnBoardingData();
    currency = settings?.currency ?? "EGP";
  }

  String exportButtonText = "";

  @override
  void initState() {
    super.initState();
    loadSettings();
    // لازم نستخدم post frame علشان نضمن إن context جاهز للترجمة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        exportButtonText = S.of(context).exportPdf;
      });
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomHistoryDetailsAppBar(
        title: widget.workSummary.weekNumber == null
            ? "${DateFormat.MMMM(LanguageService.languageCode).format(widget.dateKey!)} ${widget.dateKey!.year}"
            : "${S.of(context).the_week} - ${widget.workSummary.weekNumber}",
        buttonText: exportButtonText,
        onExport: () async {
          try {
            // 1. عرض النافذة المنبثقة واختيار التفاصيل
            final bool? showDetailsResult = await showCustomDialog(
              context,
              title: S.of(context).exportOptions,
              message: S.of(context).showDailyDetails,
              barrierDismissible: true,
              lightColor: Theme.of(context).colorScheme.secondary,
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
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          S.of(context).noShowSummary,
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
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all<Color>(
                          AppColors.secondary,
                        ),
                        overlayColor: WidgetStateProperty.all<Color>(
                          AppColors.secondary,
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          S.of(context).yesShowDetails,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );

            // إذا ضغط المستخدم على إلغاء، نخرج من الدالة
            if (showDetailsResult == null) {
              return;
            }

            final bool showMoreDetails = showDetailsResult;
            final isPremium = await AdMobService.isPremiumUser();

            // Check Premium Logic
            if (showMoreDetails) {
                // Detailed PDF: Premium Only
                if (!isPremium) {
                    if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Premium feature required")),
                        );
                    }
                    return;
                }
            } else {
                // Summary PDF: Free with Ad
                if (!isPremium) {
                bool adWatched = false;
                await AdMobService.showRewardedAd(
                    onUserEarnedReward: (reward) {
                    adWatched = true;
                    },
                    onAdDismissed: () {}
                );
                
                if (!adWatched) {
                    if(mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please watch the ad to export")));
                    return;
                }
                }
            }

            setState(() => exportButtonText = S.of(context).exporting);

            // ✅ أولاً: تحميل ملفات PDF assets
            // ملاحظة: يجب أن تكون initPdfAssets مجهزة لتحميل البيانات في متغيرات عامة كما ناقشنا سابقاً
            // await initPdfAssets();
            debugPrint('✅ PDF assets loaded before export');

            // ✅ ثانياً: تنفيذ عملية التصدير باستخدام القيمة التي اختارها المستخدم
            await exportWorkSummaryPdf(
              context: context,
              workSummary: widget.workSummary,
              dateKey: widget.dateKey!,
              showMoreDetails: showMoreDetails, // ⬅️ تم تمرير القيمة هنا
            );

            setState(() => exportButtonText = S.of(context).exportPdf);
          } catch (e) {
            setState(() => exportButtonText = S.of(context).exportPdf);
            debugPrint('❌ Error during PDF export: $e');
          }
        },
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ClipRect(
          child: CustomPaint(
            painter: HistoryDetailsPaint(
              alpha: Theme.maybeBrightnessOf(context) == Brightness.dark
                  ? 0.1
                  : 0.08,
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    top: 10,
                  ),
                  child: Column(
                    children: [
                      TableCalendar(
                        locale: LanguageService.languageCode,
                        // ======================= for real data
                        // firstDay: widget.workSummary.records.last.date,
                        // lastDay: widget.workSummary.records.first.date,
                        // focusedDay: widget.workSummary.records.first.date,
                        // ======================= for fake data
                        firstDay: widget.workSummary.records.first.date,
                        lastDay: widget.workSummary.records.last.date,
                        focusedDay: widget.workSummary.records.first.date,
                        // =======================
                        selectedDayPredicate: (day) => false,
                        enabledDayPredicate: (day) => true,

                        availableGestures: AvailableGestures.none,
                        onDaySelected: null,
                        rowHeight: 35,
                        daysOfWeekHeight: 25,
                        daysOfWeekStyle: DaysOfWeekStyle(
                          weekdayStyle: Theme.of(context).textTheme.labelLarge!
                              .copyWith(
                                color: Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .color!
                                    .withValues(alpha: 0.8),
                              ),
                          weekendStyle: Theme.of(context).textTheme.labelLarge!
                              .copyWith(
                                color: Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .color!
                                    .withValues(alpha: 0.8),
                              ),
                        ),

                        calendarStyle: CalendarStyle(
                          outsideDaysVisible: false,
                          outsideTextStyle: TextStyle(
                            color: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .color!
                                .withValues(alpha: 0.1),
                          ),
                          tablePadding: EdgeInsets.zero,
                          cellMargin: EdgeInsets.zero,
                          disabledTextStyle: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .color!
                                    .withValues(alpha: 0.3),
                              ),
                        ),

                        headerVisible: true,
                        headerStyle: HeaderStyle(
                          titleCentered: true,
                          formatButtonVisible: false,
                          leftChevronVisible: true,
                          rightChevronVisible: true,

                          leftChevronPadding: EdgeInsets.all(5),
                          rightChevronPadding: EdgeInsets.all(5),
                          rightChevronIcon: Icon(
                            lang == "ar" ? SolarIconsOutline.altArrowLeft : SolarIconsOutline.altArrowRight,
                            size: 18,
                            color: Theme.of(context).textTheme.labelLarge?.color
                                ?.withValues(alpha: 0.8),
                          ),
                          leftChevronIcon: Icon(
                            lang == "ar" ? SolarIconsOutline.altArrowRight : SolarIconsOutline.altArrowLeft,
                            size: 18,
                            color: Theme.of(context).textTheme.labelLarge?.color
                                ?.withValues(alpha: 0.8),
                          ),
                          leftChevronMargin: EdgeInsets.zero,
                          rightChevronMargin: EdgeInsets.zero,

                          headerMargin: EdgeInsets.only(
                            bottom: 5,
                            left: 10,
                            right: 10,
                          ),

                          titleTextFormatter: (date, locale) =>
                              "${DateFormat.MMMM(locale).format(date)} ${date.year}",
                          titleTextStyle: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        // 👇 هنا التخصيص بالألوان
                        calendarBuilders: CalendarBuilders(
                          todayBuilder: (context, day, focusedDay) =>
                              _buildDayCell(
                                context,
                                day,
                                widget.workSummary.records,
                                isToday: true,
                              ),
                          defaultBuilder: (context, day, focusedDay) =>
                              _buildDayCell(
                                context,
                                day,
                                widget.workSummary.records,
                              ),
                        ),
                      ),
                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          HistoryRichText(
                            text: widget.workSummary.records
                                .map(
                                  (record) =>
                                      record.state == RecordState.attendance ||
                                          record.state ==
                                              RecordState.holidayAttendance
                                      ? 1
                                      : 0,
                                )
                                .reduce((a, b) => a + b)
                                .toString(),
                            span: S.of(context).days,
                            label: S.of(context).attendanceDays,
                          ),
                          HistoryRichText(
                            text: widget.workSummary.records
                                .map(
                                  (record) => record.state == RecordState.absent
                                      ? 1
                                      : 0,
                                )
                                .reduce((a, b) => a + b)
                                .toString(),
                            span: S.of(context).days,
                            label: S.of(context).absentDays,
                            spanColor: Theme.of(context).colorScheme.error,
                          ),
                          HistoryRichText(
                            text: widget.workSummary.records
                                .map(
                                  (record) =>
                                      record.state == RecordState.leave ? 1 : 0,
                                )
                                .reduce((a, b) => a + b)
                                .toString(),
                            span: S.of(context).days,
                            label: S.of(context).holidayDays,
                            spanColor: AppColors.orange,
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                HistoryRichText(
                                  text: formatDecimalHours(
                                    widget.workSummary.records
                                        .map((e) {
                                          return e.attendanceHours;
                                        })
                                        .reduce((a, b) => a + b),
                                  ),
                                  span: S.of(context).hour,
                                  label: S.of(context).mainHours,
                                ),
                                SizedBox(height: 20),
                                HistoryRichText(
                                  text: formatDecimalHours(
                                    widget.workSummary.totalHours,
                                  ),
                                  span: S.of(context).hour,
                                  label: S.of(context).totalHours,
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                HistoryRichText(
                                  text: formatDecimalHours(
                                    widget.workSummary.records
                                        .map((e) => e.extraHours)
                                        .reduce((a, b) => a + b),
                                  ),
                                  span: S.of(context).hour,
                                  label: S.of(context).extraHours,
                                  spanColor: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                                SizedBox(height: 20),
                                HistoryRichText(
                                  text: widget.workSummary.totalSalary
                                      .toStringAsFixed(2),
                                  span: currency,
                                  label: S.of(context).totalSalary,
                                  spanColor: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 40),

                      AnimatedListChildren(
                        children: widget.workSummary.records
                            .map(
                              (record) => RecordCard(
                                record: RecordCardData(record: record),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HistoryDetailsPaint extends CustomPainter {
  final Color color;
  final double alpha;

  HistoryDetailsPaint({this.color = AppColors.primary, this.alpha = 0.1});

  @override
  void paint(Canvas canvas, Size size) {
    // ارسم الشكل البيضاوي (الظل)
    final ovalPaint = Paint()
      ..color = color.withValues(alpha: alpha)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 70);

    final ovalRect = Rect.fromCenter(
      center: Offset(0, 00),
      width: size.width * 0.5,
      height: size.height * 0.8,
    );
    final ovalRect2 = Rect.fromCenter(
      center: Offset(size.width, 0),
      width: size.width * 0.5,
      height: size.height * 0.8,
    );

    canvas.drawOval(ovalRect, ovalPaint);

    canvas.drawOval(ovalRect2, ovalPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

Widget _buildDayCell(
  BuildContext context,
  DateTime day,
  List<RecordModel> records, {
  bool isToday = false,
}) {
  final attendedDays = Map.fromEntries(
    records
        .where((r) => r.state == RecordState.attendance)
        .map((r) => MapEntry(DateUtils.dateOnly(r.date), r)),
  );
  final holidayAttendedDays = Map.fromEntries(
    records
        .where((r) => r.state == RecordState.holidayAttendance)
        .map((r) => MapEntry(DateUtils.dateOnly(r.date), r)),
  );
  final absentDays = Map.fromEntries(
    records
        .where((r) => r.state == RecordState.absent)
        .map((r) => MapEntry(DateUtils.dateOnly(r.date), r)),
  );
  final holidayDays = Map.fromEntries(
    records
        .where((r) => r.state == RecordState.leave)
        .map((r) => MapEntry(DateUtils.dateOnly(r.date), r)),
  );

  final dateKey = DateUtils.dateOnly(day);

  RecordModel? recordToShow;
  Color bgColor = Colors.transparent;

  if (attendedDays.containsKey(dateKey)) {
    bgColor = Theme.of(context).colorScheme.primary;
    recordToShow = attendedDays[dateKey];
  } else if (holidayAttendedDays.containsKey(dateKey)) {
    bgColor = Colors.indigoAccent;
    recordToShow = holidayAttendedDays[dateKey];
  } else if (absentDays.containsKey(dateKey)) {
    bgColor = AppColors.red;
    recordToShow = absentDays[dateKey];
  } else if (holidayDays.containsKey(dateKey)) {
    bgColor = AppColors.orange;
    recordToShow = holidayDays[dateKey];
  }

  return GestureDetector(
    onTap: () async {
      if (recordToShow != null) {
         await AdMobService.showInterstitialAd(
          onAdDismissed: () {
            if (context.mounted) {
              RecordCardData(record: recordToShow!).showRecordDetails(context);
            }
          }
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('No record for this day')));
      }
    },
    child: Container(
      margin: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: isToday
            ? Border.all(color: Theme.of(context).colorScheme.primary, width: 2)
            : null,
      ),
      alignment: Alignment.center,
      child: Text(
        '${day.day}',
        style: TextStyle(
          color: bgColor == Colors.transparent ? Colors.black87 : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
