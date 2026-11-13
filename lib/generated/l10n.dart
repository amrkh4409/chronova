// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Chronova`
  String get onboarding_welcomeTitle {
    return Intl.message(
      'Chronova',
      name: 'onboarding_welcomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to the Time and Salary Management App`
  String get onboarding_welcomeSubtitle {
    return Intl.message(
      'Welcome to the Time and Salary Management App',
      name: 'onboarding_welcomeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Easily track your working hours and calculate your salary with precision. Manage vacations and overtime effortlessly—all in one app.`
  String get onboarding_welcomeText {
    return Intl.message(
      'Easily track your working hours and calculate your salary with precision. Manage vacations and overtime effortlessly—all in one app.',
      name: 'onboarding_welcomeText',
      desc: '',
      args: [],
    );
  }

  /// `Start setup`
  String get onboarding_welcomeButton {
    return Intl.message(
      'Start setup',
      name: 'onboarding_welcomeButton',
      desc: '',
      args: [],
    );
  }

  /// `Set Working Hours and Log Method`
  String get onboarding_step1_title {
    return Intl.message(
      'Set Working Hours and Log Method',
      name: 'onboarding_step1_title',
      desc: '',
      args: [],
    );
  }

  /// `Define your daily working hours and choose the log method (weekly or monthly). If you choose weekly, select the start day of the week.`
  String get onboarding_step1_subtitle {
    return Intl.message(
      'Define your daily working hours and choose the log method (weekly or monthly). If you choose weekly, select the start day of the week.',
      name: 'onboarding_step1_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Working Hours`
  String get onboarding_step1_dropdown_workhours_hint {
    return Intl.message(
      'Working Hours',
      name: 'onboarding_step1_dropdown_workhours_hint',
      desc: '',
      args: [],
    );
  }

  /// `{count} Hour`
  String onboarding_step1_dropdown_workhours_options(String count) {
    return Intl.message(
      '$count Hour',
      name: 'onboarding_step1_dropdown_workhours_options',
      desc: '',
      args: [count],
    );
  }

  /// `Log Method`
  String get onboarding_step1_dropdown_howCalcHistory_hint {
    return Intl.message(
      'Log Method',
      name: 'onboarding_step1_dropdown_howCalcHistory_hint',
      desc: '',
      args: [],
    );
  }

  /// `Weekly`
  String get onboarding_step1_dropdown_howCalcHistory_option1 {
    return Intl.message(
      'Weekly',
      name: 'onboarding_step1_dropdown_howCalcHistory_option1',
      desc: '',
      args: [],
    );
  }

  /// `Monthly`
  String get onboarding_step1_dropdown_howCalcHistory_option2 {
    return Intl.message(
      'Monthly',
      name: 'onboarding_step1_dropdown_howCalcHistory_option2',
      desc: '',
      args: [],
    );
  }

  /// `Start Day of the Week`
  String get onboarding_step1_dropdown_weekBeginningDayOptions_hint {
    return Intl.message(
      'Start Day of the Week',
      name: 'onboarding_step1_dropdown_weekBeginningDayOptions_hint',
      desc: '',
      args: [],
    );
  }

  /// `Determine Holiday Days`
  String get onboarding_step2_title {
    return Intl.message(
      'Determine Holiday Days',
      name: 'onboarding_step2_title',
      desc: '',
      args: [],
    );
  }

  /// `Select your official holiday.\nYou can add more than one holiday if necessary.`
  String get onboarding_step2_subtitle {
    return Intl.message(
      'Select your official holiday.\nYou can add more than one holiday if necessary.',
      name: 'onboarding_step2_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Select Days`
  String get onboarding_step2_dropdown_holiday_hint {
    return Intl.message(
      'Select Days',
      name: 'onboarding_step2_dropdown_holiday_hint',
      desc: '',
      args: [],
    );
  }

  /// `Preparing Basic and Additional Wages`
  String get onboarding_step3_title {
    return Intl.message(
      'Preparing Basic and Additional Wages',
      name: 'onboarding_step3_title',
      desc: '',
      args: [],
    );
  }

  /// `Specify the base wage and overtime wage, and choose the currency you wish to use for calculation.`
  String get onboarding_step3_subtitle {
    return Intl.message(
      'Specify the base wage and overtime wage, and choose the currency you wish to use for calculation.',
      name: 'onboarding_step3_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Select Currency`
  String get onboarding_step3_select_currency {
    return Intl.message(
      'Select Currency',
      name: 'onboarding_step3_select_currency',
      desc: '',
      args: [],
    );
  }

  /// `Overtime Pay`
  String get onboarding_step3_dropdown_overtimeRate_hint {
    return Intl.message(
      'Overtime Pay',
      name: 'onboarding_step3_dropdown_overtimeRate_hint',
      desc: '',
      args: [],
    );
  }

  /// `You're Ready to Get Started`
  String get onboarding_step4_title {
    return Intl.message(
      'You\'re Ready to Get Started',
      name: 'onboarding_step4_title',
      desc: '',
      args: [],
    );
  }

  /// `Your data has been successfully set up. You can now start using the app to manage your time and salary. You can also log in or create an account to sync and save your data.`
  String get onboarding_step4_subtitle {
    return Intl.message(
      'Your data has been successfully set up. You can now start using the app to manage your time and salary. You can also log in or create an account to sync and save your data.',
      name: 'onboarding_step4_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Login or Create an account`
  String get onboarding_step4_register_button {
    return Intl.message(
      'Login or Create an account',
      name: 'onboarding_step4_register_button',
      desc: '',
      args: [],
    );
  }

  /// `Quick Statistics For This {period}`
  String home_statistics_title(String period) {
    return Intl.message(
      'Quick Statistics For This $period',
      name: 'home_statistics_title',
      desc: '',
      args: [period],
    );
  }

  /// `Working Days This {period}`
  String home_records_title(String period) {
    return Intl.message(
      'Working Days This $period',
      name: 'home_records_title',
      desc: '',
      args: [period],
    );
  }

  /// `Basic Hours`
  String get home_statistics_time_card_label1 {
    return Intl.message(
      'Basic Hours',
      name: 'home_statistics_time_card_label1',
      desc: '',
      args: [],
    );
  }

  /// `Extra Time Hours`
  String get home_statistics_time_card_label2 {
    return Intl.message(
      'Extra Time Hours',
      name: 'home_statistics_time_card_label2',
      desc: '',
      args: [],
    );
  }

  /// `Total Working Hours`
  String get home_statistics_time_card_label3 {
    return Intl.message(
      'Total Working Hours',
      name: 'home_statistics_time_card_label3',
      desc: '',
      args: [],
    );
  }

  /// `Expected Salary`
  String get home_statistics_salary_card_label {
    return Intl.message(
      'Expected Salary',
      name: 'home_statistics_salary_card_label',
      desc: '',
      args: [],
    );
  }

  /// `Working Days`
  String get home_statistics_days_card_label {
    return Intl.message(
      'Working Days',
      name: 'home_statistics_days_card_label',
      desc: '',
      args: [],
    );
  }

  /// `Work Timer`
  String get timer_screen_timer_title {
    return Intl.message(
      'Work Timer',
      name: 'timer_screen_timer_title',
      desc: '',
      args: [],
    );
  }

  /// `Daily Target`
  String get timer_screen_timer_target_label {
    return Intl.message(
      'Daily Target',
      name: 'timer_screen_timer_target_label',
      desc: '',
      args: [],
    );
  }

  /// `Start Time`
  String get timer_screen_timer_check_in_label {
    return Intl.message(
      'Start Time',
      name: 'timer_screen_timer_check_in_label',
      desc: '',
      args: [],
    );
  }

  /// `End Time`
  String get timer_screen_timer_check_out_label {
    return Intl.message(
      'End Time',
      name: 'timer_screen_timer_check_out_label',
      desc: '',
      args: [],
    );
  }

  /// `Overtime`
  String get timer_screen_timer_extra_time_label {
    return Intl.message(
      'Overtime',
      name: 'timer_screen_timer_extra_time_label',
      desc: '',
      args: [],
    );
  }

  /// `Daily Wage`
  String get timer_screen_fixed_salary {
    return Intl.message(
      'Daily Wage',
      name: 'timer_screen_fixed_salary',
      desc: '',
      args: [],
    );
  }

  /// `Current Wage`
  String get timer_screen_total_salary {
    return Intl.message(
      'Current Wage',
      name: 'timer_screen_total_salary',
      desc: '',
      args: [],
    );
  }

  /// `Start Work`
  String get timer_screen_check_in_button {
    return Intl.message(
      'Start Work',
      name: 'timer_screen_check_in_button',
      desc: '',
      args: [],
    );
  }

  /// `End Work`
  String get timer_screen_check_out_button {
    return Intl.message(
      'End Work',
      name: 'timer_screen_check_out_button',
      desc: '',
      args: [],
    );
  }

  /// `Take a Break`
  String get timer_screen_pause_button {
    return Intl.message(
      'Take a Break',
      name: 'timer_screen_pause_button',
      desc: '',
      args: [],
    );
  }

  /// `Resume Work`
  String get timer_screen_resume_button {
    return Intl.message(
      'Resume Work',
      name: 'timer_screen_resume_button',
      desc: '',
      args: [],
    );
  }

  /// `Day Already Recorded`
  String get timer_screen_record_already_exist_dialog_title {
    return Intl.message(
      'Day Already Recorded',
      name: 'timer_screen_record_already_exist_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to re-record the check-in time and replace the previous record?`
  String get timer_screen_record_already_exist_dialog_content {
    return Intl.message(
      'Do you want to re-record the check-in time and replace the previous record?',
      name: 'timer_screen_record_already_exist_dialog_content',
      desc: '',
      args: [],
    );
  }

  /// `It's a Day Off`
  String get timer_screen_record_its_holiday_dialog_title {
    return Intl.message(
      'It\'s a Day Off',
      name: 'timer_screen_record_its_holiday_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `This day is marked as a holiday. Do you want to start the timer anyway?`
  String get timer_screen_record_its_holiday_dialog_content {
    return Intl.message(
      'This day is marked as a holiday. Do you want to start the timer anyway?',
      name: 'timer_screen_record_its_holiday_dialog_content',
      desc: '',
      args: [],
    );
  }

  /// `Records`
  String get recordsTitle {
    return Intl.message(
      'Records',
      name: 'recordsTitle',
      desc: '',
      args: [],
    );
  }

  /// `No records found`
  String get noRecords {
    return Intl.message(
      'No records found',
      name: 'noRecords',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get loading {
    return Intl.message(
      'Loading...',
      name: 'loading',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred`
  String get errorOccurred {
    return Intl.message(
      'An error occurred',
      name: 'errorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Delete Record`
  String get deleteRecord {
    return Intl.message(
      'Delete Record',
      name: 'deleteRecord',
      desc: '',
      args: [],
    );
  }

  /// `View Details`
  String get viewDetails {
    return Intl.message(
      'View Details',
      name: 'viewDetails',
      desc: '',
      args: [],
    );
  }

  /// `Attendance Days`
  String get attendanceDays {
    return Intl.message(
      'Attendance Days',
      name: 'attendanceDays',
      desc: '',
      args: [],
    );
  }

  /// `Absent Days`
  String get absentDays {
    return Intl.message(
      'Absent Days',
      name: 'absentDays',
      desc: '',
      args: [],
    );
  }

  /// `Leave Days`
  String get holidayDays {
    return Intl.message(
      'Leave Days',
      name: 'holidayDays',
      desc: '',
      args: [],
    );
  }

  /// `Main Work Hours`
  String get mainHours {
    return Intl.message(
      'Main Work Hours',
      name: 'mainHours',
      desc: '',
      args: [],
    );
  }

  /// `Extra Hours`
  String get extraHours {
    return Intl.message(
      'Extra Hours',
      name: 'extraHours',
      desc: '',
      args: [],
    );
  }

  /// `Total Hours`
  String get totalHours {
    return Intl.message(
      'Total Hours',
      name: 'totalHours',
      desc: '',
      args: [],
    );
  }

  /// `Total Salary`
  String get totalSalary {
    return Intl.message(
      'Total Salary',
      name: 'totalSalary',
      desc: '',
      args: [],
    );
  }

  /// `No record for this day`
  String get noRecordForThisDay {
    return Intl.message(
      'No record for this day',
      name: 'noRecordForThisDay',
      desc: '',
      args: [],
    );
  }

  /// `Report Export Options`
  String get exportOptions {
    return Intl.message(
      'Report Export Options',
      name: 'exportOptions',
      desc: '',
      args: [],
    );
  }

  /// `Would you like to show daily attendance details or just the summary?`
  String get showDailyDetails {
    return Intl.message(
      'Would you like to show daily attendance details or just the summary?',
      name: 'showDailyDetails',
      desc: '',
      args: [],
    );
  }

  /// `Yes, show details`
  String get yesShowDetails {
    return Intl.message(
      'Yes, show details',
      name: 'yesShowDetails',
      desc: '',
      args: [],
    );
  }

  /// `No, show summary`
  String get noShowSummary {
    return Intl.message(
      'No, show summary',
      name: 'noShowSummary',
      desc: '',
      args: [],
    );
  }

  /// `Export PDF`
  String get exportPdf {
    return Intl.message(
      'Export PDF',
      name: 'exportPdf',
      desc: '',
      args: [],
    );
  }

  /// `Exporting...`
  String get exporting {
    return Intl.message(
      'Exporting...',
      name: 'exporting',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get bottom_navigation_home {
    return Intl.message(
      'Home',
      name: 'bottom_navigation_home',
      desc: '',
      args: [],
    );
  }

  /// `Timer`
  String get bottom_navigation_timer {
    return Intl.message(
      'Timer',
      name: 'bottom_navigation_timer',
      desc: '',
      args: [],
    );
  }

  /// `History`
  String get bottom_navigation_history {
    return Intl.message(
      'History',
      name: 'bottom_navigation_history',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get bottom_navigation_settings {
    return Intl.message(
      'Settings',
      name: 'bottom_navigation_settings',
      desc: '',
      args: [],
    );
  }

  /// `Saturday`
  String get saturday {
    return Intl.message(
      'Saturday',
      name: 'saturday',
      desc: '',
      args: [],
    );
  }

  /// `Sunday`
  String get sunday {
    return Intl.message(
      'Sunday',
      name: 'sunday',
      desc: '',
      args: [],
    );
  }

  /// `Monday`
  String get monday {
    return Intl.message(
      'Monday',
      name: 'monday',
      desc: '',
      args: [],
    );
  }

  /// `Tuesday`
  String get tuesday {
    return Intl.message(
      'Tuesday',
      name: 'tuesday',
      desc: '',
      args: [],
    );
  }

  /// `Wednesday`
  String get wednesday {
    return Intl.message(
      'Wednesday',
      name: 'wednesday',
      desc: '',
      args: [],
    );
  }

  /// `Thursday`
  String get thursday {
    return Intl.message(
      'Thursday',
      name: 'thursday',
      desc: '',
      args: [],
    );
  }

  /// `Friday`
  String get friday {
    return Intl.message(
      'Friday',
      name: 'friday',
      desc: '',
      args: [],
    );
  }

  /// `Day`
  String get day {
    return Intl.message(
      'Day',
      name: 'day',
      desc: '',
      args: [],
    );
  }

  /// `The Day`
  String get the_day {
    return Intl.message(
      'The Day',
      name: 'the_day',
      desc: '',
      args: [],
    );
  }

  /// `Days`
  String get days {
    return Intl.message(
      'Days',
      name: 'days',
      desc: '',
      args: [],
    );
  }

  /// `The Days`
  String get the_days {
    return Intl.message(
      'The Days',
      name: 'the_days',
      desc: '',
      args: [],
    );
  }

  /// `Hour`
  String get hour {
    return Intl.message(
      'Hour',
      name: 'hour',
      desc: '',
      args: [],
    );
  }

  /// `The Hour`
  String get the_hour {
    return Intl.message(
      'The Hour',
      name: 'the_hour',
      desc: '',
      args: [],
    );
  }

  /// `Hours`
  String get hours {
    return Intl.message(
      'Hours',
      name: 'hours',
      desc: '',
      args: [],
    );
  }

  /// `The Hours`
  String get the_hours {
    return Intl.message(
      'The Hours',
      name: 'the_hours',
      desc: '',
      args: [],
    );
  }

  /// `Weekly`
  String get weekly {
    return Intl.message(
      'Weekly',
      name: 'weekly',
      desc: '',
      args: [],
    );
  }

  /// `Monthly`
  String get monthly {
    return Intl.message(
      'Monthly',
      name: 'monthly',
      desc: '',
      args: [],
    );
  }

  /// `The Weekly`
  String get the_weekly {
    return Intl.message(
      'The Weekly',
      name: 'the_weekly',
      desc: '',
      args: [],
    );
  }

  /// `The Monthly`
  String get the_monthly {
    return Intl.message(
      'The Monthly',
      name: 'the_monthly',
      desc: '',
      args: [],
    );
  }

  /// `Week`
  String get week {
    return Intl.message(
      'Week',
      name: 'week',
      desc: '',
      args: [],
    );
  }

  /// `Month`
  String get month {
    return Intl.message(
      'Month',
      name: 'month',
      desc: '',
      args: [],
    );
  }

  /// `The Week`
  String get the_week {
    return Intl.message(
      'The Week',
      name: 'the_week',
      desc: '',
      args: [],
    );
  }

  /// `The Month`
  String get the_month {
    return Intl.message(
      'The Month',
      name: 'the_month',
      desc: '',
      args: [],
    );
  }

  /// `Wage`
  String get wage {
    return Intl.message(
      'Wage',
      name: 'wage',
      desc: '',
      args: [],
    );
  }

  /// `The Wage`
  String get the_wage {
    return Intl.message(
      'The Wage',
      name: 'the_wage',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get total {
    return Intl.message(
      'Total',
      name: 'total',
      desc: '',
      args: [],
    );
  }

  /// `The Total`
  String get the_total {
    return Intl.message(
      'The Total',
      name: 'the_total',
      desc: '',
      args: [],
    );
  }

  /// `Check Out`
  String get check_out {
    return Intl.message(
      'Check Out',
      name: 'check_out',
      desc: '',
      args: [],
    );
  }

  /// `Check Out`
  String get the_check_out {
    return Intl.message(
      'Check Out',
      name: 'the_check_out',
      desc: '',
      args: [],
    );
  }

  /// `Check In`
  String get check_in {
    return Intl.message(
      'Check In',
      name: 'check_in',
      desc: '',
      args: [],
    );
  }

  /// `Check In`
  String get the_check_in {
    return Intl.message(
      'Check In',
      name: 'the_check_in',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get get_started {
    return Intl.message(
      'Get Started',
      name: 'get_started',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Previous`
  String get previous {
    return Intl.message(
      'Previous',
      name: 'previous',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Replace`
  String get replace {
    return Intl.message(
      'Replace',
      name: 'replace',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Select From the List`
  String get dropdown_multi_select {
    return Intl.message(
      'Select From the List',
      name: 'dropdown_multi_select',
      desc: '',
      args: [],
    );
  }

  /// `Start Anyway`
  String get start_anyway {
    return Intl.message(
      'Start Anyway',
      name: 'start_anyway',
      desc: '',
      args: [],
    );
  }

  /// `Please fill all fields`
  String get please_fill_all_fields {
    return Intl.message(
      'Please fill all fields',
      name: 'please_fill_all_fields',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get create_account {
    return Intl.message(
      'Create Account',
      name: 'create_account',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message(
      'Register',
      name: 'register',
      desc: '',
      args: [],
    );
  }

  /// `Data saved successfully`
  String get data_saved_successfully {
    return Intl.message(
      'Data saved successfully',
      name: 'data_saved_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Changes saved`
  String get changes_saved {
    return Intl.message(
      'Changes saved',
      name: 'changes_saved',
      desc: '',
      args: [],
    );
  }

  /// `Time and Salary`
  String get time_and_salary {
    return Intl.message(
      'Time and Salary',
      name: 'time_and_salary',
      desc: '',
      args: [],
    );
  }

  /// `Salary`
  String get salary {
    return Intl.message(
      'Salary',
      name: 'salary',
      desc: '',
      args: [],
    );
  }

  /// `Main Salary Per Hour`
  String get main_salary_per_hour {
    return Intl.message(
      'Main Salary Per Hour',
      name: 'main_salary_per_hour',
      desc: '',
      args: [],
    );
  }

  /// `Extra Time Per Hour`
  String get extra_time_salary_per_hour {
    return Intl.message(
      'Extra Time Per Hour',
      name: 'extra_time_salary_per_hour',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get save_changes {
    return Intl.message(
      'Save Changes',
      name: 'save_changes',
      desc: '',
      args: [],
    );
  }

  /// `Settings saved successfully!`
  String get settings_saved_successfully {
    return Intl.message(
      'Settings saved successfully!',
      name: 'settings_saved_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Work Time Settings`
  String get work_time_settings {
    return Intl.message(
      'Work Time Settings',
      name: 'work_time_settings',
      desc: '',
      args: [],
    );
  }

  /// `Holidays Settings`
  String get holidays_settings {
    return Intl.message(
      'Holidays Settings',
      name: 'holidays_settings',
      desc: '',
      args: [],
    );
  }

  /// `Salary Settings`
  String get salary_settings {
    return Intl.message(
      'Salary Settings',
      name: 'salary_settings',
      desc: '',
      args: [],
    );
  }

  /// `Extra Time & Currency`
  String get extra_time_and_currency {
    return Intl.message(
      'Extra Time & Currency',
      name: 'extra_time_and_currency',
      desc: '',
      args: [],
    );
  }

  /// `About App`
  String get about_app {
    return Intl.message(
      'About App',
      name: 'about_app',
      desc: '',
      args: [],
    );
  }

  /// `App Version`
  String get app_version {
    return Intl.message(
      'App Version',
      name: 'app_version',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use`
  String get terms_of_use {
    return Intl.message(
      'Terms of Use',
      name: 'terms_of_use',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get contact_us {
    return Intl.message(
      'Contact Us',
      name: 'contact_us',
      desc: '',
      args: [],
    );
  }

  /// `We'd love to hear from you! If you have any questions, suggestions, or feedback, please don't hesitate to reach out.`
  String get contact_us_description {
    return Intl.message(
      'We\'d love to hear from you! If you have any questions, suggestions, or feedback, please don\'t hesitate to reach out.',
      name: 'contact_us_description',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get phone {
    return Intl.message(
      'Phone',
      name: 'phone',
      desc: '',
      args: [],
    );
  }

  /// `Website`
  String get website {
    return Intl.message(
      'Website',
      name: 'website',
      desc: '',
      args: [],
    );
  }

  /// `Social Media`
  String get social_media {
    return Intl.message(
      'Social Media',
      name: 'social_media',
      desc: '',
      args: [],
    );
  }

  /// `Send Email`
  String get send_email {
    return Intl.message(
      'Send Email',
      name: 'send_email',
      desc: '',
      args: [],
    );
  }

  /// `Call Us`
  String get call_us {
    return Intl.message(
      'Call Us',
      name: 'call_us',
      desc: '',
      args: [],
    );
  }

  /// `Visit Website`
  String get visit_website {
    return Intl.message(
      'Visit Website',
      name: 'visit_website',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Manage your profile information`
  String get profile_description {
    return Intl.message(
      'Manage your profile information',
      name: 'profile_description',
      desc: '',
      args: [],
    );
  }

  /// `Manage time and salary information`
  String get time_and_salary_description {
    return Intl.message(
      'Manage time and salary information',
      name: 'time_and_salary_description',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Manage notification settings`
  String get notifications_description {
    return Intl.message(
      'Manage notification settings',
      name: 'notifications_description',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message(
      'Language',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `Change app language`
  String get language_description {
    return Intl.message(
      'Change app language',
      name: 'language_description',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get appearance {
    return Intl.message(
      'Appearance',
      name: 'appearance',
      desc: '',
      args: [],
    );
  }

  /// `Manage theme and appearance`
  String get appearance_description {
    return Intl.message(
      'Manage theme and appearance',
      name: 'appearance_description',
      desc: '',
      args: [],
    );
  }

  /// `Data Management`
  String get data_management {
    return Intl.message(
      'Data Management',
      name: 'data_management',
      desc: '',
      args: [],
    );
  }

  /// `Manage cloud sync and stored data`
  String get data_management_description {
    return Intl.message(
      'Manage cloud sync and stored data',
      name: 'data_management_description',
      desc: '',
      args: [],
    );
  }

  /// `Information about the app`
  String get about_app_description {
    return Intl.message(
      'Information about the app',
      name: 'about_app_description',
      desc: '',
      args: [],
    );
  }

  /// `Theme Mode`
  String get theme_mode {
    return Intl.message(
      'Theme Mode',
      name: 'theme_mode',
      desc: '',
      args: [],
    );
  }

  /// `Light Mode`
  String get light_mode {
    return Intl.message(
      'Light Mode',
      name: 'light_mode',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get dark_mode {
    return Intl.message(
      'Dark Mode',
      name: 'dark_mode',
      desc: '',
      args: [],
    );
  }

  /// `Use System Settings`
  String get system_mode {
    return Intl.message(
      'Use System Settings',
      name: 'system_mode',
      desc: '',
      args: [],
    );
  }

  /// `Use light theme`
  String get light_mode_description {
    return Intl.message(
      'Use light theme',
      name: 'light_mode_description',
      desc: '',
      args: [],
    );
  }

  /// `Use dark theme`
  String get dark_mode_description {
    return Intl.message(
      'Use dark theme',
      name: 'dark_mode_description',
      desc: '',
      args: [],
    );
  }

  /// `Follow device theme preference`
  String get system_mode_description {
    return Intl.message(
      'Follow device theme preference',
      name: 'system_mode_description',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications_toggle {
    return Intl.message(
      'Notifications',
      name: 'notifications_toggle',
      desc: '',
      args: [],
    );
  }

  /// `Enable or disable app notifications`
  String get notifications_toggle_description {
    return Intl.message(
      'Enable or disable app notifications',
      name: 'notifications_toggle_description',
      desc: '',
      args: [],
    );
  }

  /// `Select Language`
  String get select_language {
    return Intl.message(
      'Select Language',
      name: 'select_language',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get arabic {
    return Intl.message(
      'Arabic',
      name: 'arabic',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message(
      'English',
      name: 'english',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get auth_sign_in_title {
    return Intl.message(
      'Sign In',
      name: 'auth_sign_in_title',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back!`
  String get auth_sign_in_welcome {
    return Intl.message(
      'Welcome Back!',
      name: 'auth_sign_in_welcome',
      desc: '',
      args: [],
    );
  }

  /// `Track your work hours effortlessly.`
  String get auth_sign_in_subtitle {
    return Intl.message(
      'Track your work hours effortlessly.',
      name: 'auth_sign_in_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get auth_sign_in_email_label {
    return Intl.message(
      'Email',
      name: 'auth_sign_in_email_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get auth_sign_in_email_hint {
    return Intl.message(
      'Enter your email',
      name: 'auth_sign_in_email_hint',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get auth_sign_in_password_label {
    return Intl.message(
      'Password',
      name: 'auth_sign_in_password_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get auth_sign_in_password_hint {
    return Intl.message(
      'Enter your password',
      name: 'auth_sign_in_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get auth_sign_in_forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'auth_sign_in_forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get auth_sign_in_button {
    return Intl.message(
      'Sign In',
      name: 'auth_sign_in_button',
      desc: '',
      args: [],
    );
  }

  /// `OR`
  String get auth_sign_in_or {
    return Intl.message(
      'OR',
      name: 'auth_sign_in_or',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Google`
  String get auth_sign_in_google {
    return Intl.message(
      'Sign in with Google',
      name: 'auth_sign_in_google',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account? `
  String get auth_sign_in_no_account {
    return Intl.message(
      'Don\'t have an account? ',
      name: 'auth_sign_in_no_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get auth_sign_in_sign_up {
    return Intl.message(
      'Sign Up',
      name: 'auth_sign_in_sign_up',
      desc: '',
      args: [],
    );
  }

  /// `Signed in successfully!`
  String get auth_sign_in_success {
    return Intl.message(
      'Signed in successfully!',
      name: 'auth_sign_in_success',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get auth_sign_up_title {
    return Intl.message(
      'Sign Up',
      name: 'auth_sign_up_title',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get auth_sign_up_welcome {
    return Intl.message(
      'Create Account',
      name: 'auth_sign_up_welcome',
      desc: '',
      args: [],
    );
  }

  /// `Sign up to get started`
  String get auth_sign_up_subtitle {
    return Intl.message(
      'Sign up to get started',
      name: 'auth_sign_up_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get auth_sign_up_full_name_label {
    return Intl.message(
      'Full Name',
      name: 'auth_sign_up_full_name_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your full name`
  String get auth_sign_up_full_name_hint {
    return Intl.message(
      'Enter your full name',
      name: 'auth_sign_up_full_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get auth_sign_up_email_label {
    return Intl.message(
      'Email',
      name: 'auth_sign_up_email_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get auth_sign_up_email_hint {
    return Intl.message(
      'Enter your email',
      name: 'auth_sign_up_email_hint',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get auth_sign_up_password_label {
    return Intl.message(
      'Password',
      name: 'auth_sign_up_password_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get auth_sign_up_password_hint {
    return Intl.message(
      'Enter your password',
      name: 'auth_sign_up_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get auth_sign_up_confirm_password_label {
    return Intl.message(
      'Confirm Password',
      name: 'auth_sign_up_confirm_password_label',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter your password`
  String get auth_sign_up_confirm_password_hint {
    return Intl.message(
      'Re-enter your password',
      name: 'auth_sign_up_confirm_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get auth_sign_up_button {
    return Intl.message(
      'Sign Up',
      name: 'auth_sign_up_button',
      desc: '',
      args: [],
    );
  }

  /// `OR`
  String get auth_sign_up_or {
    return Intl.message(
      'OR',
      name: 'auth_sign_up_or',
      desc: '',
      args: [],
    );
  }

  /// `Sign up with Google`
  String get auth_sign_up_google {
    return Intl.message(
      'Sign up with Google',
      name: 'auth_sign_up_google',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get auth_sign_up_have_account {
    return Intl.message(
      'Already have an account? ',
      name: 'auth_sign_up_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get auth_sign_up_sign_in {
    return Intl.message(
      'Sign In',
      name: 'auth_sign_up_sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Account created successfully!`
  String get auth_sign_up_success {
    return Intl.message(
      'Account created successfully!',
      name: 'auth_sign_up_success',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get auth_forgot_password_title {
    return Intl.message(
      'Reset Password',
      name: 'auth_forgot_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get auth_forgot_password_heading {
    return Intl.message(
      'Forgot Password?',
      name: 'auth_forgot_password_heading',
      desc: '',
      args: [],
    );
  }

  /// `No worries! Enter your email address and we'll send you a link to reset your password.`
  String get auth_forgot_password_subtitle {
    return Intl.message(
      'No worries! Enter your email address and we\'ll send you a link to reset your password.',
      name: 'auth_forgot_password_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get auth_forgot_password_email_label {
    return Intl.message(
      'Email Address',
      name: 'auth_forgot_password_email_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get auth_forgot_password_email_hint {
    return Intl.message(
      'Enter your email',
      name: 'auth_forgot_password_email_hint',
      desc: '',
      args: [],
    );
  }

  /// `Send Reset Link`
  String get auth_forgot_password_button {
    return Intl.message(
      'Send Reset Link',
      name: 'auth_forgot_password_button',
      desc: '',
      args: [],
    );
  }

  /// `Back to Sign In`
  String get auth_forgot_password_back {
    return Intl.message(
      'Back to Sign In',
      name: 'auth_forgot_password_back',
      desc: '',
      args: [],
    );
  }

  /// `Password reset email sent to {email}`
  String auth_forgot_password_success(String email) {
    return Intl.message(
      'Password reset email sent to $email',
      name: 'auth_forgot_password_success',
      desc: '',
      args: [email],
    );
  }

  /// `What happens next?`
  String get auth_forgot_password_info_title {
    return Intl.message(
      'What happens next?',
      name: 'auth_forgot_password_info_title',
      desc: '',
      args: [],
    );
  }

  /// `1. Check your email inbox`
  String get auth_forgot_password_step1 {
    return Intl.message(
      '1. Check your email inbox',
      name: 'auth_forgot_password_step1',
      desc: '',
      args: [],
    );
  }

  /// `2. Click the reset link`
  String get auth_forgot_password_step2 {
    return Intl.message(
      '2. Click the reset link',
      name: 'auth_forgot_password_step2',
      desc: '',
      args: [],
    );
  }

  /// `3. Enter your new password`
  String get auth_forgot_password_step3 {
    return Intl.message(
      '3. Enter your new password',
      name: 'auth_forgot_password_step3',
      desc: '',
      args: [],
    );
  }

  /// `4. Sign in with new password`
  String get auth_forgot_password_step4 {
    return Intl.message(
      '4. Sign in with new password',
      name: 'auth_forgot_password_step4',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the email? Check your spam folder or try again.`
  String get auth_forgot_password_help {
    return Intl.message(
      'Didn\'t receive the email? Check your spam folder or try again.',
      name: 'auth_forgot_password_help',
      desc: '',
      args: [],
    );
  }

  /// `Verify Your Email`
  String get auth_email_verification_title {
    return Intl.message(
      'Verify Your Email',
      name: 'auth_email_verification_title',
      desc: '',
      args: [],
    );
  }

  /// `Verify Your Email Address`
  String get auth_email_verification_heading {
    return Intl.message(
      'Verify Your Email Address',
      name: 'auth_email_verification_heading',
      desc: '',
      args: [],
    );
  }

  /// `We've sent a verification link to\n{email}`
  String auth_email_verification_subtitle(String email) {
    return Intl.message(
      'We\'ve sent a verification link to\n$email',
      name: 'auth_email_verification_subtitle',
      desc: '',
      args: [email],
    );
  }

  /// `1. Check your email inbox`
  String get auth_email_verification_step1 {
    return Intl.message(
      '1. Check your email inbox',
      name: 'auth_email_verification_step1',
      desc: '',
      args: [],
    );
  }

  /// `2. Click the verification link`
  String get auth_email_verification_step2 {
    return Intl.message(
      '2. Click the verification link',
      name: 'auth_email_verification_step2',
      desc: '',
      args: [],
    );
  }

  /// `3. Return to this app`
  String get auth_email_verification_step3 {
    return Intl.message(
      '3. Return to this app',
      name: 'auth_email_verification_step3',
      desc: '',
      args: [],
    );
  }

  /// `We're automatically checking your verification status every 3 seconds`
  String get auth_email_verification_auto_check {
    return Intl.message(
      'We\'re automatically checking your verification status every 3 seconds',
      name: 'auth_email_verification_auto_check',
      desc: '',
      args: [],
    );
  }

  /// `Resend Verification Email`
  String get auth_email_verification_resend {
    return Intl.message(
      'Resend Verification Email',
      name: 'auth_email_verification_resend',
      desc: '',
      args: [],
    );
  }

  /// `Resend in {seconds}s`
  String auth_email_verification_resend_countdown(int seconds) {
    return Intl.message(
      'Resend in ${seconds}s',
      name: 'auth_email_verification_resend_countdown',
      desc: '',
      args: [seconds],
    );
  }

  /// `I've Verified My Email`
  String get auth_email_verification_manual_check {
    return Intl.message(
      'I\'ve Verified My Email',
      name: 'auth_email_verification_manual_check',
      desc: '',
      args: [],
    );
  }

  /// `Sign Out`
  String get auth_email_verification_sign_out {
    return Intl.message(
      'Sign Out',
      name: 'auth_email_verification_sign_out',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the email? Check your spam folder.`
  String get auth_email_verification_help {
    return Intl.message(
      'Didn\'t receive the email? Check your spam folder.',
      name: 'auth_email_verification_help',
      desc: '',
      args: [],
    );
  }

  /// `Verification email sent! Check your inbox.`
  String get auth_email_verification_sent {
    return Intl.message(
      'Verification email sent! Check your inbox.',
      name: 'auth_email_verification_sent',
      desc: '',
      args: [],
    );
  }

  /// `Email verified successfully!`
  String get auth_email_verification_success {
    return Intl.message(
      'Email verified successfully!',
      name: 'auth_email_verification_success',
      desc: '',
      args: [],
    );
  }

  /// `Checking verification status...`
  String get auth_email_verification_checking {
    return Intl.message(
      'Checking verification status...',
      name: 'auth_email_verification_checking',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get auth_change_password_title {
    return Intl.message(
      'Change Password',
      name: 'auth_change_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Change Your Password`
  String get auth_change_password_heading {
    return Intl.message(
      'Change Your Password',
      name: 'auth_change_password_heading',
      desc: '',
      args: [],
    );
  }

  /// `Enter your current password and choose a new one`
  String get auth_change_password_subtitle {
    return Intl.message(
      'Enter your current password and choose a new one',
      name: 'auth_change_password_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get auth_change_password_current_label {
    return Intl.message(
      'Current Password',
      name: 'auth_change_password_current_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your current password`
  String get auth_change_password_current_hint {
    return Intl.message(
      'Enter your current password',
      name: 'auth_change_password_current_hint',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get auth_change_password_new_label {
    return Intl.message(
      'New Password',
      name: 'auth_change_password_new_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your new password`
  String get auth_change_password_new_hint {
    return Intl.message(
      'Enter your new password',
      name: 'auth_change_password_new_hint',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get auth_change_password_confirm_label {
    return Intl.message(
      'Confirm New Password',
      name: 'auth_change_password_confirm_label',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter your new password`
  String get auth_change_password_confirm_hint {
    return Intl.message(
      'Re-enter your new password',
      name: 'auth_change_password_confirm_hint',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get auth_change_password_button {
    return Intl.message(
      'Change Password',
      name: 'auth_change_password_button',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully!`
  String get auth_change_password_success {
    return Intl.message(
      'Password changed successfully!',
      name: 'auth_change_password_success',
      desc: '',
      args: [],
    );
  }

  /// `Password Tips`
  String get auth_change_password_tips_title {
    return Intl.message(
      'Password Tips',
      name: 'auth_change_password_tips_title',
      desc: '',
      args: [],
    );
  }

  /// `Use at least 8 characters`
  String get auth_change_password_tip1 {
    return Intl.message(
      'Use at least 8 characters',
      name: 'auth_change_password_tip1',
      desc: '',
      args: [],
    );
  }

  /// `Mix uppercase and lowercase`
  String get auth_change_password_tip2 {
    return Intl.message(
      'Mix uppercase and lowercase',
      name: 'auth_change_password_tip2',
      desc: '',
      args: [],
    );
  }

  /// `Include numbers and symbols`
  String get auth_change_password_tip3 {
    return Intl.message(
      'Include numbers and symbols',
      name: 'auth_change_password_tip3',
      desc: '',
      args: [],
    );
  }

  /// `Avoid common words`
  String get auth_change_password_tip4 {
    return Intl.message(
      'Avoid common words',
      name: 'auth_change_password_tip4',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get auth_error_email_required {
    return Intl.message(
      'Email is required',
      name: 'auth_error_email_required',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid email`
  String get auth_error_email_invalid {
    return Intl.message(
      'Enter a valid email',
      name: 'auth_error_email_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Password is required`
  String get auth_error_password_required {
    return Intl.message(
      'Password is required',
      name: 'auth_error_password_required',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters`
  String get auth_error_password_weak {
    return Intl.message(
      'Password must be at least 6 characters',
      name: 'auth_error_password_weak',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get auth_error_passwords_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'auth_error_passwords_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Full name is required`
  String get auth_error_full_name_required {
    return Intl.message(
      'Full name is required',
      name: 'auth_error_full_name_required',
      desc: '',
      args: [],
    );
  }

  /// `Full name must be at least 2 characters`
  String get auth_error_full_name_length {
    return Intl.message(
      'Full name must be at least 2 characters',
      name: 'auth_error_full_name_length',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your current password`
  String get auth_error_current_password_required {
    return Intl.message(
      'Please enter your current password',
      name: 'auth_error_current_password_required',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a new password`
  String get auth_error_new_password_required {
    return Intl.message(
      'Please enter a new password',
      name: 'auth_error_new_password_required',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters`
  String get auth_error_new_password_weak {
    return Intl.message(
      'Password must be at least 6 characters',
      name: 'auth_error_new_password_weak',
      desc: '',
      args: [],
    );
  }

  /// `New password must be different from current password`
  String get auth_error_new_password_same {
    return Intl.message(
      'New password must be different from current password',
      name: 'auth_error_new_password_same',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your new password`
  String get auth_error_confirm_password_required {
    return Intl.message(
      'Please confirm your new password',
      name: 'auth_error_confirm_password_required',
      desc: '',
      args: [],
    );
  }

  /// `User not found. Please check your email and try again.`
  String get auth_error_user_not_found {
    return Intl.message(
      'User not found. Please check your email and try again.',
      name: 'auth_error_user_not_found',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect password. Please try again.`
  String get auth_error_wrong_password {
    return Intl.message(
      'Incorrect password. Please try again.',
      name: 'auth_error_wrong_password',
      desc: '',
      args: [],
    );
  }

  /// `This email is already registered.`
  String get auth_error_email_in_use {
    return Intl.message(
      'This email is already registered.',
      name: 'auth_error_email_in_use',
      desc: '',
      args: [],
    );
  }

  /// `Password is too weak. Please use a stronger password.`
  String get auth_error_weak_password {
    return Intl.message(
      'Password is too weak. Please use a stronger password.',
      name: 'auth_error_weak_password',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email address.`
  String get auth_error_invalid_email {
    return Intl.message(
      'Invalid email address.',
      name: 'auth_error_invalid_email',
      desc: '',
      args: [],
    );
  }

  /// `Network error. Please check your connection.`
  String get auth_error_network {
    return Intl.message(
      'Network error. Please check your connection.',
      name: 'auth_error_network',
      desc: '',
      args: [],
    );
  }

  /// `Too many attempts. Please try again later.`
  String get auth_error_too_many_requests {
    return Intl.message(
      'Too many attempts. Please try again later.',
      name: 'auth_error_too_many_requests',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred. Please try again.`
  String get auth_error_generic {
    return Intl.message(
      'An error occurred. Please try again.',
      name: 'auth_error_generic',
      desc: '',
      args: [],
    );
  }

  /// `Current password is incorrect`
  String get auth_error_current_password_wrong {
    return Intl.message(
      'Current password is incorrect',
      name: 'auth_error_current_password_wrong',
      desc: '',
      args: [],
    );
  }

  /// `Please sign out and sign in again before changing password`
  String get auth_error_requires_recent_login {
    return Intl.message(
      'Please sign out and sign in again before changing password',
      name: 'auth_error_requires_recent_login',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to logout?`
  String get logout_confirmation {
    return Intl.message(
      'Are you sure you want to logout?',
      name: 'logout_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get error {
    return Intl.message(
      'Error',
      name: 'error',
      desc: '',
      args: [],
    );
  }

  /// `Account Information`
  String get account_information {
    return Intl.message(
      'Account Information',
      name: 'account_information',
      desc: '',
      args: [],
    );
  }

  /// `Account Created`
  String get account_created {
    return Intl.message(
      'Account Created',
      name: 'account_created',
      desc: '',
      args: [],
    );
  }

  /// `Currency`
  String get currency {
    return Intl.message(
      'Currency',
      name: 'currency',
      desc: '',
      args: [],
    );
  }

  /// `Subscription Status`
  String get subscription_status {
    return Intl.message(
      'Subscription Status',
      name: 'subscription_status',
      desc: '',
      args: [],
    );
  }

  /// `Subscription Expires`
  String get subscription_expires {
    return Intl.message(
      'Subscription Expires',
      name: 'subscription_expires',
      desc: '',
      args: [],
    );
  }

  /// `Actions`
  String get actions {
    return Intl.message(
      'Actions',
      name: 'actions',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get edit_profile {
    return Intl.message(
      'Edit Profile',
      name: 'edit_profile',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get change_password {
    return Intl.message(
      'Change Password',
      name: 'change_password',
      desc: '',
      args: [],
    );
  }

  /// `Email Not Verified`
  String get email_not_verified {
    return Intl.message(
      'Email Not Verified',
      name: 'email_not_verified',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated successfully!`
  String get profile_updated_successfully {
    return Intl.message(
      'Profile updated successfully!',
      name: 'profile_updated_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Tap to change photo`
  String get tap_to_change_photo {
    return Intl.message(
      'Tap to change photo',
      name: 'tap_to_change_photo',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get full_name {
    return Intl.message(
      'Full Name',
      name: 'full_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter your full name`
  String get enter_full_name {
    return Intl.message(
      'Enter your full name',
      name: 'enter_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your full name`
  String get please_enter_full_name {
    return Intl.message(
      'Please enter your full name',
      name: 'please_enter_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Name must be at least 2 characters`
  String get name_too_short {
    return Intl.message(
      'Name must be at least 2 characters',
      name: 'name_too_short',
      desc: '',
      args: [],
    );
  }

  /// `Email address cannot be changed`
  String get email_cannot_be_changed {
    return Intl.message(
      'Email address cannot be changed',
      name: 'email_cannot_be_changed',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully!`
  String get password_changed_successfully {
    return Intl.message(
      'Password changed successfully!',
      name: 'password_changed_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get current_password {
    return Intl.message(
      'Current Password',
      name: 'current_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter your current password`
  String get enter_current_password {
    return Intl.message(
      'Enter your current password',
      name: 'enter_current_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your current password`
  String get please_enter_current_password {
    return Intl.message(
      'Please enter your current password',
      name: 'please_enter_current_password',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_password {
    return Intl.message(
      'New Password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter your new password`
  String get enter_new_password {
    return Intl.message(
      'Enter your new password',
      name: 'enter_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a new password`
  String get please_enter_new_password {
    return Intl.message(
      'Please enter a new password',
      name: 'please_enter_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters`
  String get password_must_be_at_least_6_characters {
    return Intl.message(
      'Password must be at least 6 characters',
      name: 'password_must_be_at_least_6_characters',
      desc: '',
      args: [],
    );
  }

  /// `New password must be different from current password`
  String get new_password_same_as_current {
    return Intl.message(
      'New password must be different from current password',
      name: 'new_password_same_as_current',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirm_new_password {
    return Intl.message(
      'Confirm New Password',
      name: 'confirm_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter your new password`
  String get enter_confirm_password {
    return Intl.message(
      'Re-enter your new password',
      name: 'enter_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get please_confirm_password {
    return Intl.message(
      'Please confirm your password',
      name: 'please_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_do_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_do_not_match',
      desc: '',
      args: [],
    );
  }

  /// `For security, you'll need to enter your current password to make changes.`
  String get password_change_info {
    return Intl.message(
      'For security, you\'ll need to enter your current password to make changes.',
      name: 'password_change_info',
      desc: '',
      args: [],
    );
  }

  /// `Current password is incorrect`
  String get current_password_incorrect {
    return Intl.message(
      'Current password is incorrect',
      name: 'current_password_incorrect',
      desc: '',
      args: [],
    );
  }

  /// `Password is too weak. Please use a stronger password.`
  String get password_too_weak {
    return Intl.message(
      'Password is too weak. Please use a stronger password.',
      name: 'password_too_weak',
      desc: '',
      args: [],
    );
  }

  /// `Please sign out and sign in again before changing password`
  String get please_login_again {
    return Intl.message(
      'Please sign out and sign in again before changing password',
      name: 'please_login_again',
      desc: '',
      args: [],
    );
  }

  /// `Subscription`
  String get subscription {
    return Intl.message(
      'Subscription',
      name: 'subscription',
      desc: '',
      args: [],
    );
  }

  /// `Subscription purchased successfully!`
  String get subscriptionPurchaseSuccess {
    return Intl.message(
      'Subscription purchased successfully!',
      name: 'subscriptionPurchaseSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Purchases restored successfully!`
  String get subscriptionRestoreSuccess {
    return Intl.message(
      'Purchases restored successfully!',
      name: 'subscriptionRestoreSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Premium Active`
  String get subscriptionActive {
    return Intl.message(
      'Premium Active',
      name: 'subscriptionActive',
      desc: '',
      args: [],
    );
  }

  /// `Free Plan`
  String get subscriptionFree {
    return Intl.message(
      'Free Plan',
      name: 'subscriptionFree',
      desc: '',
      args: [],
    );
  }

  /// `Expires on`
  String get expiresOn {
    return Intl.message(
      'Expires on',
      name: 'expiresOn',
      desc: '',
      args: [],
    );
  }

  /// `days remaining`
  String get daysRemaining {
    return Intl.message(
      'days remaining',
      name: 'daysRemaining',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited Cloud Sync`
  String get unlimitedCloudSync {
    return Intl.message(
      'Unlimited Cloud Sync',
      name: 'unlimitedCloudSync',
      desc: '',
      args: [],
    );
  }

  /// `Advanced Notifications`
  String get advancedNotifications {
    return Intl.message(
      'Advanced Notifications',
      name: 'advancedNotifications',
      desc: '',
      args: [],
    );
  }

  /// `PDF Export`
  String get pdfExport {
    return Intl.message(
      'PDF Export',
      name: 'pdfExport',
      desc: '',
      args: [],
    );
  }

  /// `Detailed Analytics`
  String get detailedAnalytics {
    return Intl.message(
      'Detailed Analytics',
      name: 'detailedAnalytics',
      desc: '',
      args: [],
    );
  }

  /// `Custom Themes`
  String get customThemes {
    return Intl.message(
      'Custom Themes',
      name: 'customThemes',
      desc: '',
      args: [],
    );
  }

  /// `Priority Support`
  String get prioritySupport {
    return Intl.message(
      'Priority Support',
      name: 'prioritySupport',
      desc: '',
      args: [],
    );
  }

  /// `Premium Features`
  String get premiumFeatures {
    return Intl.message(
      'Premium Features',
      name: 'premiumFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Premium Monthly`
  String get premiumMonthly {
    return Intl.message(
      'Premium Monthly',
      name: 'premiumMonthly',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe to Premium`
  String get subscribeToPremium {
    return Intl.message(
      'Subscribe to Premium',
      name: 'subscribeToPremium',
      desc: '',
      args: [],
    );
  }

  /// `Auto-renews monthly. Cancel anytime.`
  String get subscriptionAutoRenew {
    return Intl.message(
      'Auto-renews monthly. Cancel anytime.',
      name: 'subscriptionAutoRenew',
      desc: '',
      args: [],
    );
  }

  /// `Restoring...`
  String get restoring {
    return Intl.message(
      'Restoring...',
      name: 'restoring',
      desc: '',
      args: [],
    );
  }

  /// `Restore Purchases`
  String get restorePurchases {
    return Intl.message(
      'Restore Purchases',
      name: 'restorePurchases',
      desc: '',
      args: [],
    );
  }

  /// `Manage Subscription`
  String get manageSubscription {
    return Intl.message(
      'Manage Subscription',
      name: 'manageSubscription',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get startDate {
    return Intl.message(
      'Start Date',
      name: 'startDate',
      desc: '',
      args: [],
    );
  }

  /// `Expiry Date`
  String get expiryDate {
    return Intl.message(
      'Expiry Date',
      name: 'expiryDate',
      desc: '',
      args: [],
    );
  }

  /// `Auto Renew`
  String get autoRenew {
    return Intl.message(
      'Auto Renew',
      name: 'autoRenew',
      desc: '',
      args: [],
    );
  }

  /// `To cancel your subscription, go to Google Play Store > Subscriptions`
  String get manageSubscriptionNote {
    return Intl.message(
      'To cancel your subscription, go to Google Play Store > Subscriptions',
      name: 'manageSubscriptionNote',
      desc: '',
      args: [],
    );
  }

  /// `Free`
  String get free {
    return Intl.message(
      'Free',
      name: 'free',
      desc: '',
      args: [],
    );
  }

  /// `Premium`
  String get premium {
    return Intl.message(
      'Premium',
      name: 'premium',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
