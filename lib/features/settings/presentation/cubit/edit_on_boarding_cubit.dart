import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/notifications/automatic_local_notifications.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';

class EditOnBoardingCubit extends Cubit<OnBoardingData> {
  EditOnBoardingCubit() : super(OnBoardingData()) {
    loadExistingData();
  }

  /// 🟢 Load existing onboarding data from storage
  Future<void> loadExistingData() async {
    final data = await LocalStorageService.getOnBoardingData();
    if (data != null) {
      emit(data);
    }
  }

  /// 🟢 Update specific fields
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

  void updateWorkHours(int workHours) {
    emit(state.copyWith(workHours: workHours));
  }

  void updatePeriod(String period) {
    emit(state.copyWith(period: period));
  }

  void updateWeekBeginningDay(String day) {
    emit(state.copyWith(weekBeginningDayOptions: day));
  }

  void updateSalary(double salary) {
    emit(state.copyWith(salary: salary));
  }

  void updateMainSalaryPerHour(double salaryPerHour) {
    emit(state.copyWith(mainSalaryPerHour: salaryPerHour));
  }

  void updateExtraTimeSalaryPerHour(double salaryPerHour) {
    emit(state.copyWith(extraTimeSalaryPerHour: salaryPerHour));
  }

  void updateCurrency(String currency) {
    emit(state.copyWith(currency: currency));
  }

  void saveHolidays(List<String> selectedDays) {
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
    }
  }

  /// ✅ Save all changes to storage
  Future<void> saveAllData() async {
    await LocalStorageService.saveOnBoardingData(state);
    await AutomaticLocalNotifications().setMonthlyNotifications();
  }
}
