import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/on_boarding/domain/models/custom_dropdown_item.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/features/on_boarding/presentation/components/custom_dorpdown_menu.dart';
import 'package:chronova/features/on_boarding/presentation/components/custom_dropdown_menu_multi_select.dart';
import 'package:chronova/features/on_boarding/presentation/components/custom_text_field.dart';
import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/features/settings/presentation/cubit/edit_on_boarding_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solar_icons/solar_icons.dart';

class EditTimeAndSalaryScreen extends StatefulWidget {
  const EditTimeAndSalaryScreen({super.key});

  @override
  State<EditTimeAndSalaryScreen> createState() => _EditTimeAndSalaryScreenState();
}

class _EditTimeAndSalaryScreenState extends State<EditTimeAndSalaryScreen> {
  late EditOnBoardingCubit cubit;
  
  // Controllers for text fields
  final TextEditingController totalSalaryController = TextEditingController();
  final TextEditingController dailySalaryController = TextEditingController();
  final TextEditingController hourlySalaryController = TextEditingController();

  // State variables
  int? selectedWorkHour;
  String? selectedPeriod;
  String? selectedWeekStart;
  List<CustomDropdownItem> selectedHolidays = [];
  double? selectedOvertimeRate;
  String? selectedCurrency;

  bool disabledWeekBeginningDay = true;
  bool isLoading = true;
  bool isSaving = false;

  late List<CustomDropdownItem> workHoursOptions;
  late List<CustomDropdownItem> howCalcHistoryOptions;
  late List<CustomDropdownItem> weekBeginningDayOptions;
  late List<CustomDropdownItem> holidayOptions;
  late List<CustomDropdownItem> overtimeRateOptions;
  late List<CustomDropdownItem> currencies;

  @override
  void initState() {
    super.initState();
    cubit = EditOnBoardingCubit();
    _initializeDropdowns();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // Load existing data after first frame
    if (isLoading) {
      _loadExistingData();
    }
  }

  void _initializeDropdowns() {
    // Work hours options
    List<int> workHours = List.generate(12, (index) => index + 1);
    workHoursOptions = workHours
        .map((e) => CustomDropdownItem(label: "$e ${S.current.hours}", value: e))
        .toList();

    // Period options
    howCalcHistoryOptions = [
      CustomDropdownItem(
        label: S.current.onboarding_step1_dropdown_howCalcHistory_option1,
        value: "weekly",
      ),
      CustomDropdownItem(
        label: S.current.onboarding_step1_dropdown_howCalcHistory_option2,
        value: "monthly",
      ),
    ];

    // Week beginning day options
    weekBeginningDayOptions = [
      CustomDropdownItem(label: S.current.saturday, value: "saturday"),
      CustomDropdownItem(label: S.current.sunday, value: "sunday"),
      CustomDropdownItem(label: S.current.monday, value: "monday"),
      CustomDropdownItem(label: S.current.tuesday, value: "tuesday"),
      CustomDropdownItem(label: S.current.wednesday, value: "wednesday"),
      CustomDropdownItem(label: S.current.thursday, value: "thursday"),
      CustomDropdownItem(label: S.current.friday, value: "friday"),
    ];

    // Holiday options (same as week days)
    holidayOptions = [
      CustomDropdownItem(label: S.current.saturday, value: "saturday"),
      CustomDropdownItem(label: S.current.sunday, value: "sunday"),
      CustomDropdownItem(label: S.current.monday, value: "monday"),
      CustomDropdownItem(label: S.current.tuesday, value: "tuesday"),
      CustomDropdownItem(label: S.current.wednesday, value: "wednesday"),
      CustomDropdownItem(label: S.current.thursday, value: "thursday"),
      CustomDropdownItem(label: S.current.friday, value: "friday"),
    ];

    // Overtime rate options
    overtimeRateOptions = [
      CustomDropdownItem(label: "1x", value: 1),
      CustomDropdownItem(label: "1.5x", value: 1.5),
      CustomDropdownItem(label: "2x", value: 2),
      CustomDropdownItem(label: "3x", value: 3),
      CustomDropdownItem(label: "4x", value: 4),
    ];

    // Currency options
    final lang = LanguageService.languageCode;
    currencies = [
      CustomDropdownItem(
        label: lang == 'ar' ? "(EGP) الجنيه المصري" : "(EGP) Egyptian Pound",
        value: "EGP",
      ),
      CustomDropdownItem(
        label: lang == 'ar' ? "(USD) دولار أمريكي" : "(USD) US Dollar",
        value: "USD",
      ),
      CustomDropdownItem(
        label: lang == 'ar' ? "(EUR) اليورو" : "(EUR) Euro",
        value: "EUR",
      ),
      CustomDropdownItem(
        label: lang == 'ar' ? "(SAR) ريال سعودي" : "(SAR) Saudi Riyal",
        value: "SAR",
      ),
    ];
  }

  Future<void> _loadExistingData() async {
    setState(() {
      isLoading = true;
    });

    await cubit.loadExistingData();
    
    final data = cubit.state;
    
    setState(() {
      // Pre-fill all fields with existing data
      selectedWorkHour = data.workHours;
      selectedPeriod = data.period;
      selectedWeekStart = data.weekBeginningDayOptions;
      selectedOvertimeRate = data.extraTimeSalaryPerHour;
      selectedCurrency = data.currency;
      
      // Set week beginning day dropdown state
      disabledWeekBeginningDay = selectedPeriod != "weekly";
      
      // Pre-fill holidays
      if (data.weeklyHolidays != null) {
        selectedHolidays = data.weeklyHolidays!
            .map((day) => CustomDropdownItem(
                  label: _getTranslatedDay(day),
                  value: day,
                ))
            .toList();
      } else if (data.monthlyHolidaysDaysNames != null) {
        selectedHolidays = data.monthlyHolidaysDaysNames!
            .map((day) => CustomDropdownItem(
                  label: _getTranslatedDay(day),
                  value: day,
                ))
            .toList();
      }
      
      // Pre-fill salary fields
      if (data.salary != null) {
        totalSalaryController.text = data.salary!.toStringAsFixed(2);
      }
      if (data.mainSalaryPerHour != null) {
        hourlySalaryController.text = data.mainSalaryPerHour!.toStringAsFixed(2);
        _calculateDailySalary();
      }
      
      isLoading = false;
    });
  }

  String _getTranslatedDay(String day) {
    switch (day.toLowerCase()) {
      case 'saturday':
        return S.of(context).saturday;
      case 'sunday':
        return S.of(context).sunday;
      case 'monday':
        return S.of(context).monday;
      case 'tuesday':
        return S.of(context).tuesday;
      case 'wednesday':
        return S.of(context).wednesday;
      case 'thursday':
        return S.of(context).thursday;
      case 'friday':
        return S.of(context).friday;
      default:
        return day;
    }
  }

  void _calculateSalary() {
    if (totalSalaryController.text.isEmpty) return;

    final total = double.tryParse(totalSalaryController.text) ?? 0.0;
    final state = cubit.state;

    if (state.workHours == null || state.holidays == null) return;

    int totalDays = state.period == "weekly" ? 7 : 30;
    int workDays = totalDays - state.holidays!;

    double daily = total / workDays;
    double hourly = daily / state.workHours!;

    dailySalaryController.text = daily.toStringAsFixed(2);
    hourlySalaryController.text = hourly.toStringAsFixed(2);

    cubit.updateSalary(total);
    cubit.updateMainSalaryPerHour(hourly);
  }

  void _calculateDailySalary() {
    final state = cubit.state;
    if (state.mainSalaryPerHour == null || state.workHours == null || state.holidays == null) return;

    int totalDays = state.period == "weekly" ? 7 : 30;
    int workDays = totalDays - state.holidays!;

    double daily = state.mainSalaryPerHour! * state.workHours!;
    dailySalaryController.text = daily.toStringAsFixed(2);
  }

  Future<void> _saveChanges() async {
    // Validate all required fields
    if (selectedWorkHour == null ||
        selectedPeriod == null ||
        (selectedPeriod == "weekly" && selectedWeekStart == null) ||
        selectedHolidays.isEmpty ||
        totalSalaryController.text.isEmpty ||
        selectedOvertimeRate == null ||
        selectedCurrency == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            S.of(context).please_fill_all_fields,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
          ),
          backgroundColor: Theme.of(context).colorScheme.onError,
        ),
      );
      return;
    }

    setState(() {
      isSaving = true;
    });

    // Save all data
    await cubit.saveAllData();

    setState(() {
      isSaving = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            S.of(context).settings_saved_successfully,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                ),
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    totalSalaryController.dispose();
    dailySalaryController.dispose();
    hourlySalaryController.dispose();
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).time_and_salary),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return BlocProvider.value(
      value: cubit,
      child: Stack(
        children: [
          Scaffold(
            appBar: CustomSettingsAppBar(
              title: S.of(context).time_and_salary,

            ),
            body: SafeArea(
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Section: Work Hours & Period
                      _buildSectionTitle(S.of(context).work_time_settings),
                      const SizedBox(height: 15),
                      
                      CustomDropdownMenu(
                        hint: S.of(context).onboarding_step1_dropdown_workhours_hint,
                        items: workHoursOptions,
                        initialValue: selectedWorkHour,
                        onSelected: (value) {
                          setState(() {
                            selectedWorkHour = value;
                            cubit.updateWorkHours(value as int);
                            _calculateSalary();
                          });
                        },
                      ),
                      const SizedBox(height: 15),
                      
                      CustomDropdownMenu(
                        hint: S.of(context).onboarding_step1_dropdown_howCalcHistory_hint,
                        items: howCalcHistoryOptions,
                        initialValue: selectedPeriod,
                        onSelected: (value) {
                          setState(() {
                            selectedPeriod = value;
                            cubit.updatePeriod(value as String);
                            disabledWeekBeginningDay = value != "weekly";
                            _calculateSalary();
                          });
                        },
                      ),
                      const SizedBox(height: 15),
                      
                      CustomDropdownMenu(
                        hint: S.of(context).onboarding_step1_dropdown_weekBeginningDayOptions_hint,
                        items: weekBeginningDayOptions,
                        initialValue: selectedWeekStart,
                        disabled: disabledWeekBeginningDay,
                        onSelected: (value) {
                          setState(() {
                            selectedWeekStart = value;
                            cubit.updateWeekBeginningDay(value as String);
                          });
                        },
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Section: Holidays
                      _buildSectionTitle(S.of(context).holidays_settings),
                      const SizedBox(height: 15),
                      
                      CustomDropdownMenuMultiSelect(
                        options: holidayOptions,
                        placeholder: S.of(context).onboarding_step2_dropdown_holiday_hint,
                        initialSelectedValues: selectedHolidays,
                        onChanged: (value) {
                          setState(() {
                            selectedHolidays = value;
                            cubit.saveHolidays(
                              value.map((e) => e.value as String).toList(),
                            );
                            _calculateSalary();
                          });
                        },
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Section: Salary
                      _buildSectionTitle(S.of(context).salary_settings),
                      const SizedBox(height: 15),
                      
                      CustomTextField(
                        controller: totalSalaryController,
                        hintText: selectedPeriod == "weekly"
                            ? "${S.of(context).wage} ${S.of(context).the_week}"
                            : "${S.of(context).wage} ${S.of(context).the_month}",
                        keyboardType: TextInputType.number,
                        onChanged: (_) => _calculateSalary(),
                      ),
                      const SizedBox(height: 10),
                      
                      Opacity(
                        opacity: 0.7,
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomTextField(
                                controller: dailySalaryController,
                                hintText: "${S.of(context).wage} ${S.of(context).the_day}",
                                readOnly: true,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              SolarIconsOutline.repeatOneMinimalistic,
                              color: Theme.of(context).colorScheme.primary,
                              size: 24,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: CustomTextField(
                                controller: hourlySalaryController,
                                hintText: "${S.of(context).wage} ${S.of(context).the_hour}",
                                readOnly: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Section: Extra Time & Currency
                      _buildSectionTitle(S.of(context).extra_time_and_currency),
                      const SizedBox(height: 15),
                      
                      CustomDropdownMenu(
                        hint: S.of(context).onboarding_step3_dropdown_overtimeRate_hint,
                        items: overtimeRateOptions,
                        initialValue: selectedOvertimeRate,
                        onSelected: (value) {
                          setState(() {
                            selectedOvertimeRate = (value as num).toDouble();
                            cubit.updateExtraTimeSalaryPerHour(selectedOvertimeRate!);
                          });
                        },
                      ),
                      const SizedBox(height: 15),
                      
                      CustomDropdownMenu(
                        hint: S.of(context).onboarding_step3_select_currency,
                        items: currencies,
                        initialValue: selectedCurrency,
                        onSelected: (value) {
                          setState(() {
                            selectedCurrency = value;
                            cubit.updateCurrency(value as String);
                          });
                        },
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Save Button
                      ElevatedButton(
                        onPressed: isSaving ? null : _saveChanges,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          disabledBackgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                          disabledForegroundColor: Colors.white.withOpacity(0.5),
                        ),
                        child: isSaving
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : Text(S.of(context).save_changes),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (isSaving)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
    );
  }
}
