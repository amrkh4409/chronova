
import 'dart:developer';

import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/services/notifications/local_notifications_service.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';

class AutomaticLocalNotifications {
  Future<void> setMonthlyNotifications() async {
    final lang = LanguageService.languageCode;
    final settings = await LocalStorageService.getOnBoardingData();
    if (settings == null) return;

    final period = settings.period ?? "weekly";
    final now = DateTime.now();
    final currentYear = now.year;
    final currentMonth = now.month;

    // 🧹 امسح إشعارات الشهر السابق فقط
    final previousMonth = currentMonth == 1 ? 12 : currentMonth - 1;
    final previousYear = currentMonth == 1 ? currentYear - 1 : currentYear;
    await _cancelMonthlyNotifications(previousYear, previousMonth);

    // 🗓️ تحديد أيام الإجازات
    final List<DateTime> holidays = (period == "weekly")
        ? getMonthlyHolidays(
            currentYear,
            currentMonth,
            settings.weeklyHolidays ?? [],
          )
        : getMonthlyHolidays(
            currentYear,
            currentMonth,
            settings.monthlyHolidaysDaysNames ?? [],
          );

    // 🧭 كل أيام الشهر
    final List<DateTime> allMonthDays = List.generate(
      daysInMonth(currentYear, currentMonth),
      (i) => DateTime(currentYear, currentMonth, i + 1),
    );

    // 🚀 جدولة إشعارات بداية يوم العمل
    for (final date in allMonthDays) {
      if (date.isBefore(now)) continue;

      final isHoliday = holidays.any(
        (h) =>
            h.year == date.year && h.month == date.month && h.day == date.day,
      );
      if (isHoliday) continue;

      // ID مبني على الشهر واليوم — يضمن تميز الإشعار وسهولة حذفه لاحقًا
      final id = int.parse("$currentMonth${date.day}1");

      await LocalNotificationsService.showDateScheduleNotification(
        id: id,
        title: lang == "ar"
            ? "🌅 بداية يوم عمل جديد"
            : "🌅 A New Work Day Begins",
        body: lang == "ar"
            ? "صباح النشاط! يوم جديد يعني فرص جديدة للإنجاز 💪"
            : "Good morning! A new day means new chances to achieve 💪",
        date: date.add(const Duration(hours: 7)),
      );
    }

    // 🎉 جدولة إشعارات الإجازات
    for (final date in holidays) {
      if (date.isBefore(now)) {
        log("⏭️ Skipped past date: $date");
        continue;
      }

      final id = int.parse("$currentMonth${date.day}2");
      await LocalNotificationsService.showDateScheduleNotification(
        id: id,
        title: lang == "ar"
            ? "🎉 صباح الخير! اليوم إجازة"
            : "🎉 Good Morning! It’s a Holiday",
        body: lang == "ar"
            ? "خد يوم راحة مستحق! استمتع بيومك واسترخِ 😌"
            : "Take a well-deserved break! Enjoy your day and relax 😌",
        date: date.add(const Duration(hours: 7)),
      );
    }
  }

  /// 🔧 دالة تمسح إشعارات شهر معين فقط بناءً على الـ ID
  Future<void> _cancelMonthlyNotifications(int year, int month) async {
    final days = daysInMonth(year, month);
    for (int day = 1; day <= days; day++) {
      final workId = int.parse("$month${day}1");
      final holidayId = int.parse("$month${day}2");
      await LocalNotificationsService.cancelNotification(workId);
      await LocalNotificationsService.cancelNotification(holidayId);
    }
  }
}
