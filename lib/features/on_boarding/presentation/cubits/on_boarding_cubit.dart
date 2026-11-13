import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/notifications/automatic_local_notifications.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';

class OnBoardingCubit extends Cubit<OnBoardingData> {
  OnBoardingCubit() : super(OnBoardingData());

  /// 🟢 تحديث البيانات من أي شاشة
  void updateData(OnBoardingData newData) {
    emit(
      state.copyWith(
        workHours: newData.workHours,
        period: newData.period,
        weekBeginningDayOptions: newData.weekBeginningDayOptions,
        holidays: newData.holidays,
        weeklyHolidays: newData.weeklyHolidays,
        monthlyHolidaysDaysNames: newData.monthlyHolidaysDaysNames,
        monthlyHolidays: newData.monthlyHolidays,
        salary: newData.salary,
        mainSalaryPerHour: newData.mainSalaryPerHour,
        extraTimeSalaryPerHour: newData.extraTimeSalaryPerHour,
        currency: newData.currency,
      ),
    );
  }

  void saveHolidays(List<String> selectedDays) {
    print("Selected days: $selectedDays");
    print("Current period: ${state.period}");
    if (state.period == "weekly") {
      emit(
        state.copyWith(
          holidays: selectedDays.length,
          weeklyHolidays: selectedDays,
        ),
      );
    } else if (state.period == "monthly") {
      List<DateTime> monthHolidays = getMonthlyHolidays(
        DateTime.now().year,
        DateTime.now().month,
        selectedDays,
      );
      emit(
        state.copyWith(
          holidays: monthHolidays.length,
          monthlyHolidays: monthHolidays,
          monthlyHolidaysDaysNames: selectedDays,
        ),
      );
      print(monthHolidays.length);
    }
  }

  /// ✅ حفظ البيانات بعد آخر خطوة
  Future<void> saveAllData() async {
    try {
      await LocalStorageService.saveOnBoardingData(state);
      await AutomaticLocalNotifications().setMonthlyNotifications();
      print("✅ Data saved successfully");
    } catch (e, stack) {
      print("❌ Error saving onboarding data: $e");
      print(stack);
    }
  }

  Future<bool> checkIfOnBoardingCompleted() async {
    return await LocalStorageService.checkOnBoardingData();
  }
}
