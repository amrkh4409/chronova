import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class RecordCardData {
  final RecordModel record;

  RecordCardData({required this.record});

  /// 🕓 تحديد اللغة تلقائيًا حسب الجهاز (بديل لـ ui.window.locale)
  Locale get systemLocale {
    return Locale(LanguageService.languageCode);
  }

  /// ✅ دالة مساعدة لتفصيل الوقت إلى [HH:mm] و [AM/PM]
  Map<String, String> _splitTime(DateTime time) {
    final format = DateFormat.jm(systemLocale.toLanguageTag());
    String formatted = format.format(time);

    // 🧩 نحول الأرقام العربية إلى إنجليزية
    formatted = formatted.replaceAllMapped(RegExp(r'[٠-٩]'), (match) {
      const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
      return arabicDigits.indexOf(match.group(0)!).toString();
    });

    final parts = formatted.split(' ');

    if (parts.length == 2) {
      if (systemLocale.languageCode == 'ar') {
        if (parts[1] == 'AM') {
          parts[1] = 'ص';
        } else if (parts[1] == 'PM') {
          parts[1] = 'م';
        }
      }
      return {'time': parts[0], 'period': parts[1]};
    }

    return {'time': formatted, 'period': ''};
  }

  /// 🕓 وقت الحضور
  Map<String, String> get checkInTimeParts => _splitTime(record.checkIn);

  /// 🕕 وقت الانصراف
  Map<String, String> get checkOutTimeParts => _splitTime(record.checkOut);

  /// ⏱️ مجموع الساعات (حضور + إضافي)
  // double get totalHours => record.attendanceHours + record.extraHours;
  double get totalHours {
    return record.attendanceHours + record.extraHours;
  }

  /// ⏱️ مجموع الساعات (حضور )
  double get attendanceHours => record.attendanceHours;

  /// ⏱️ مجموع الساعات (إضافي)
  double get extraHours => record.extraHours;

  /// 📅 اسم اليوم بلغة الجهاز
  String get dayName =>
      DateFormat.EEEE(systemLocale.toLanguageTag()).format(record.date);

  /// 📆 التاريخ المحلي
  String get date =>
      "${record.date.day} ${DateFormat.MMMM(systemLocale.toLanguageTag()).format(record.date)} ${record.date.year}";

  /// 💰 إجمالي اليوم
  double get totalSalary => record.totalSalary;

  /// 🔖 الحالة (يوم عمل / غياب / إجازة)
  String get stateLabel {
    switch (record.state) {
      case RecordState.absent:
        return systemLocale.languageCode == 'ar' ? 'غياب' : 'Absent';
      case RecordState.leave:
        return systemLocale.languageCode == 'ar' ? 'إجازة' : 'Leave';
      case RecordState.attendance:
        return systemLocale.languageCode == 'ar' ? 'حضور' : 'Attendance';
      case RecordState.holidayAttendance:
        return systemLocale.languageCode == 'ar'
            ? 'حضور في عطلة'
            : 'Holiday Attendance';
    }
  }

  Color get stateColor {
    switch (record.state) {
      case RecordState.absent:
        return AppColors.red;

      case RecordState.leave:
        return AppColors.orange;

      case RecordState.attendance:
        return AppColors.primary;

      case RecordState.holidayAttendance:
        return Colors.indigoAccent;
    }
  }

  RecordState get stateEnum {
    return record.state;
  }

  Future<void> showRecordDetails(BuildContext context) {
    // final settings =  LocalStorageService.getOnBoardingData();
    final currency = "EGP";
    return showModalBottomSheet(
      useSafeArea: true,

      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      context: context,
      builder: (context) {
        final checkThemeIsDark =
            Theme.of(context).brightness == Brightness.dark;
        final containerBg = Theme.of(
          context,
        ).scaffoldBackgroundColor.withValues(alpha: checkThemeIsDark ? 0.5 : 1);
        return StatefulBuilder(
          builder: (context, setStateBottom) {
            return Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: 30,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 5,
                    width: 70,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade500.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        softWrap: true,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "$dayName\n",
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            TextSpan(
                              text: date,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                            ),
                          ],
                        ),
                      ),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            stateLabel,
                            style: Theme.of(
                              context,
                            ).textTheme.labelSmall?.copyWith(color: stateColor),
                          ),
                          SizedBox(width: 7),
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: stateColor,

                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Flex(
                    direction: Axis.horizontal,

                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 25,
                          ),
                          decoration: BoxDecoration(
                            color: containerBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: checkInTimeParts["time"],
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                    TextSpan(
                                      text: ".${checkInTimeParts["period"]}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                S.of(context).the_check_in,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 25,
                          ),
                          decoration: BoxDecoration(
                            color: containerBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: checkOutTimeParts["time"],
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                    TextSpan(
                                      text: ".${checkOutTimeParts["period"]}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                S.of(context).the_check_out,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Flex(
                    direction: Axis.horizontal,

                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 25,
                          ),
                          decoration: BoxDecoration(
                            color: containerBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: formatDecimalHours(
                                        record.extraHours,
                                      ),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                    TextSpan(
                                      text: "/${S.of(context).hour}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                S
                                    .of(context)
                                    .timer_screen_timer_extra_time_label,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 25,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.onPrimary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: formatDecimalHours(totalHours),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                    TextSpan(
                                      text: "/${S.of(context).hour}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                S.of(context).the_total,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),

                  Flex(
                    direction: Axis.horizontal,

                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 25,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.onSecondary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: totalSalary.toStringAsFixed(2),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                    TextSpan(
                                      text: " / $currency",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.secondary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "${S.of(context).wage} ${S.of(context).the_day}",
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
