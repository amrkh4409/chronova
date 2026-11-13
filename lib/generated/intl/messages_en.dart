// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(seconds) => "Resend in ${seconds}s";

  static String m1(email) => "We\'ve sent a verification link to\n${email}";

  static String m2(email) => "Password reset email sent to ${email}";

  static String m3(period) => "Working Days This ${period}";

  static String m4(period) => "Quick Statistics For This ${period}";

  static String m5(count) => "${count} Hour";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "about_app": MessageLookupByLibrary.simpleMessage("About App"),
        "about_app_description":
            MessageLookupByLibrary.simpleMessage("Information about the app"),
        "absentDays": MessageLookupByLibrary.simpleMessage("Absent Days"),
        "account_created":
            MessageLookupByLibrary.simpleMessage("Account Created"),
        "account_information":
            MessageLookupByLibrary.simpleMessage("Account Information"),
        "actions": MessageLookupByLibrary.simpleMessage("Actions"),
        "advancedNotifications":
            MessageLookupByLibrary.simpleMessage("Advanced Notifications"),
        "app_version": MessageLookupByLibrary.simpleMessage("App Version"),
        "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
        "appearance_description":
            MessageLookupByLibrary.simpleMessage("Manage theme and appearance"),
        "arabic": MessageLookupByLibrary.simpleMessage("Arabic"),
        "attendanceDays":
            MessageLookupByLibrary.simpleMessage("Attendance Days"),
        "auth_change_password_button":
            MessageLookupByLibrary.simpleMessage("Change Password"),
        "auth_change_password_confirm_hint":
            MessageLookupByLibrary.simpleMessage("Re-enter your new password"),
        "auth_change_password_confirm_label":
            MessageLookupByLibrary.simpleMessage("Confirm New Password"),
        "auth_change_password_current_hint":
            MessageLookupByLibrary.simpleMessage("Enter your current password"),
        "auth_change_password_current_label":
            MessageLookupByLibrary.simpleMessage("Current Password"),
        "auth_change_password_heading":
            MessageLookupByLibrary.simpleMessage("Change Your Password"),
        "auth_change_password_new_hint":
            MessageLookupByLibrary.simpleMessage("Enter your new password"),
        "auth_change_password_new_label":
            MessageLookupByLibrary.simpleMessage("New Password"),
        "auth_change_password_subtitle": MessageLookupByLibrary.simpleMessage(
            "Enter your current password and choose a new one"),
        "auth_change_password_success": MessageLookupByLibrary.simpleMessage(
            "Password changed successfully!"),
        "auth_change_password_tip1":
            MessageLookupByLibrary.simpleMessage("Use at least 8 characters"),
        "auth_change_password_tip2":
            MessageLookupByLibrary.simpleMessage("Mix uppercase and lowercase"),
        "auth_change_password_tip3":
            MessageLookupByLibrary.simpleMessage("Include numbers and symbols"),
        "auth_change_password_tip4":
            MessageLookupByLibrary.simpleMessage("Avoid common words"),
        "auth_change_password_tips_title":
            MessageLookupByLibrary.simpleMessage("Password Tips"),
        "auth_change_password_title":
            MessageLookupByLibrary.simpleMessage("Change Password"),
        "auth_email_verification_auto_check": MessageLookupByLibrary.simpleMessage(
            "We\'re automatically checking your verification status every 3 seconds"),
        "auth_email_verification_checking":
            MessageLookupByLibrary.simpleMessage(
                "Checking verification status..."),
        "auth_email_verification_heading":
            MessageLookupByLibrary.simpleMessage("Verify Your Email Address"),
        "auth_email_verification_help": MessageLookupByLibrary.simpleMessage(
            "Didn\'t receive the email? Check your spam folder."),
        "auth_email_verification_manual_check":
            MessageLookupByLibrary.simpleMessage("I\'ve Verified My Email"),
        "auth_email_verification_resend":
            MessageLookupByLibrary.simpleMessage("Resend Verification Email"),
        "auth_email_verification_resend_countdown": m0,
        "auth_email_verification_sent": MessageLookupByLibrary.simpleMessage(
            "Verification email sent! Check your inbox."),
        "auth_email_verification_sign_out":
            MessageLookupByLibrary.simpleMessage("Sign Out"),
        "auth_email_verification_step1":
            MessageLookupByLibrary.simpleMessage("1. Check your email inbox"),
        "auth_email_verification_step2": MessageLookupByLibrary.simpleMessage(
            "2. Click the verification link"),
        "auth_email_verification_step3":
            MessageLookupByLibrary.simpleMessage("3. Return to this app"),
        "auth_email_verification_subtitle": m1,
        "auth_email_verification_success": MessageLookupByLibrary.simpleMessage(
            "Email verified successfully!"),
        "auth_email_verification_title":
            MessageLookupByLibrary.simpleMessage("Verify Your Email"),
        "auth_error_confirm_password_required":
            MessageLookupByLibrary.simpleMessage(
                "Please confirm your new password"),
        "auth_error_current_password_required":
            MessageLookupByLibrary.simpleMessage(
                "Please enter your current password"),
        "auth_error_current_password_wrong":
            MessageLookupByLibrary.simpleMessage(
                "Current password is incorrect"),
        "auth_error_email_in_use": MessageLookupByLibrary.simpleMessage(
            "This email is already registered."),
        "auth_error_email_invalid":
            MessageLookupByLibrary.simpleMessage("Enter a valid email"),
        "auth_error_email_required":
            MessageLookupByLibrary.simpleMessage("Email is required"),
        "auth_error_full_name_length": MessageLookupByLibrary.simpleMessage(
            "Full name must be at least 2 characters"),
        "auth_error_full_name_required":
            MessageLookupByLibrary.simpleMessage("Full name is required"),
        "auth_error_generic": MessageLookupByLibrary.simpleMessage(
            "An error occurred. Please try again."),
        "auth_error_invalid_email":
            MessageLookupByLibrary.simpleMessage("Invalid email address."),
        "auth_error_network": MessageLookupByLibrary.simpleMessage(
            "Network error. Please check your connection."),
        "auth_error_new_password_required":
            MessageLookupByLibrary.simpleMessage("Please enter a new password"),
        "auth_error_new_password_same": MessageLookupByLibrary.simpleMessage(
            "New password must be different from current password"),
        "auth_error_new_password_weak": MessageLookupByLibrary.simpleMessage(
            "Password must be at least 6 characters"),
        "auth_error_password_required":
            MessageLookupByLibrary.simpleMessage("Password is required"),
        "auth_error_password_weak": MessageLookupByLibrary.simpleMessage(
            "Password must be at least 6 characters"),
        "auth_error_passwords_not_match":
            MessageLookupByLibrary.simpleMessage("Passwords do not match"),
        "auth_error_requires_recent_login":
            MessageLookupByLibrary.simpleMessage(
                "Please sign out and sign in again before changing password"),
        "auth_error_too_many_requests": MessageLookupByLibrary.simpleMessage(
            "Too many attempts. Please try again later."),
        "auth_error_user_not_found": MessageLookupByLibrary.simpleMessage(
            "User not found. Please check your email and try again."),
        "auth_error_weak_password": MessageLookupByLibrary.simpleMessage(
            "Password is too weak. Please use a stronger password."),
        "auth_error_wrong_password": MessageLookupByLibrary.simpleMessage(
            "Incorrect password. Please try again."),
        "auth_forgot_password_back":
            MessageLookupByLibrary.simpleMessage("Back to Sign In"),
        "auth_forgot_password_button":
            MessageLookupByLibrary.simpleMessage("Send Reset Link"),
        "auth_forgot_password_email_hint":
            MessageLookupByLibrary.simpleMessage("Enter your email"),
        "auth_forgot_password_email_label":
            MessageLookupByLibrary.simpleMessage("Email Address"),
        "auth_forgot_password_heading":
            MessageLookupByLibrary.simpleMessage("Forgot Password?"),
        "auth_forgot_password_help": MessageLookupByLibrary.simpleMessage(
            "Didn\'t receive the email? Check your spam folder or try again."),
        "auth_forgot_password_info_title":
            MessageLookupByLibrary.simpleMessage("What happens next?"),
        "auth_forgot_password_step1":
            MessageLookupByLibrary.simpleMessage("1. Check your email inbox"),
        "auth_forgot_password_step2":
            MessageLookupByLibrary.simpleMessage("2. Click the reset link"),
        "auth_forgot_password_step3":
            MessageLookupByLibrary.simpleMessage("3. Enter your new password"),
        "auth_forgot_password_step4": MessageLookupByLibrary.simpleMessage(
            "4. Sign in with new password"),
        "auth_forgot_password_subtitle": MessageLookupByLibrary.simpleMessage(
            "No worries! Enter your email address and we\'ll send you a link to reset your password."),
        "auth_forgot_password_success": m2,
        "auth_forgot_password_title":
            MessageLookupByLibrary.simpleMessage("Reset Password"),
        "auth_sign_in_button": MessageLookupByLibrary.simpleMessage("Sign In"),
        "auth_sign_in_email_hint":
            MessageLookupByLibrary.simpleMessage("Enter your email"),
        "auth_sign_in_email_label":
            MessageLookupByLibrary.simpleMessage("Email"),
        "auth_sign_in_forgot_password":
            MessageLookupByLibrary.simpleMessage("Forgot Password?"),
        "auth_sign_in_google":
            MessageLookupByLibrary.simpleMessage("Sign in with Google"),
        "auth_sign_in_no_account":
            MessageLookupByLibrary.simpleMessage("Don\'t have an account? "),
        "auth_sign_in_or": MessageLookupByLibrary.simpleMessage("OR"),
        "auth_sign_in_password_hint":
            MessageLookupByLibrary.simpleMessage("Enter your password"),
        "auth_sign_in_password_label":
            MessageLookupByLibrary.simpleMessage("Password"),
        "auth_sign_in_sign_up": MessageLookupByLibrary.simpleMessage("Sign Up"),
        "auth_sign_in_subtitle": MessageLookupByLibrary.simpleMessage(
            "Track your work hours effortlessly."),
        "auth_sign_in_success":
            MessageLookupByLibrary.simpleMessage("Signed in successfully!"),
        "auth_sign_in_title": MessageLookupByLibrary.simpleMessage("Sign In"),
        "auth_sign_in_welcome":
            MessageLookupByLibrary.simpleMessage("Welcome Back!"),
        "auth_sign_up_button": MessageLookupByLibrary.simpleMessage("Sign Up"),
        "auth_sign_up_confirm_password_hint":
            MessageLookupByLibrary.simpleMessage("Re-enter your password"),
        "auth_sign_up_confirm_password_label":
            MessageLookupByLibrary.simpleMessage("Confirm Password"),
        "auth_sign_up_email_hint":
            MessageLookupByLibrary.simpleMessage("Enter your email"),
        "auth_sign_up_email_label":
            MessageLookupByLibrary.simpleMessage("Email"),
        "auth_sign_up_full_name_hint":
            MessageLookupByLibrary.simpleMessage("Enter your full name"),
        "auth_sign_up_full_name_label":
            MessageLookupByLibrary.simpleMessage("Full Name"),
        "auth_sign_up_google":
            MessageLookupByLibrary.simpleMessage("Sign up with Google"),
        "auth_sign_up_have_account":
            MessageLookupByLibrary.simpleMessage("Already have an account? "),
        "auth_sign_up_or": MessageLookupByLibrary.simpleMessage("OR"),
        "auth_sign_up_password_hint":
            MessageLookupByLibrary.simpleMessage("Enter your password"),
        "auth_sign_up_password_label":
            MessageLookupByLibrary.simpleMessage("Password"),
        "auth_sign_up_sign_in": MessageLookupByLibrary.simpleMessage("Sign In"),
        "auth_sign_up_subtitle":
            MessageLookupByLibrary.simpleMessage("Sign up to get started"),
        "auth_sign_up_success": MessageLookupByLibrary.simpleMessage(
            "Account created successfully!"),
        "auth_sign_up_title": MessageLookupByLibrary.simpleMessage("Sign Up"),
        "auth_sign_up_welcome":
            MessageLookupByLibrary.simpleMessage("Create Account"),
        "autoRenew": MessageLookupByLibrary.simpleMessage("Auto Renew"),
        "bottom_navigation_history":
            MessageLookupByLibrary.simpleMessage("History"),
        "bottom_navigation_home": MessageLookupByLibrary.simpleMessage("Home"),
        "bottom_navigation_settings":
            MessageLookupByLibrary.simpleMessage("Settings"),
        "bottom_navigation_timer":
            MessageLookupByLibrary.simpleMessage("Timer"),
        "call_us": MessageLookupByLibrary.simpleMessage("Call Us"),
        "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "change_password":
            MessageLookupByLibrary.simpleMessage("Change Password"),
        "changes_saved": MessageLookupByLibrary.simpleMessage("Changes saved"),
        "check_in": MessageLookupByLibrary.simpleMessage("Check In"),
        "check_out": MessageLookupByLibrary.simpleMessage("Check Out"),
        "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "confirm_new_password":
            MessageLookupByLibrary.simpleMessage("Confirm New Password"),
        "contact_us": MessageLookupByLibrary.simpleMessage("Contact Us"),
        "contact_us_description": MessageLookupByLibrary.simpleMessage(
            "We\'d love to hear from you! If you have any questions, suggestions, or feedback, please don\'t hesitate to reach out."),
        "create_account":
            MessageLookupByLibrary.simpleMessage("Create Account"),
        "currency": MessageLookupByLibrary.simpleMessage("Currency"),
        "current_password":
            MessageLookupByLibrary.simpleMessage("Current Password"),
        "current_password_incorrect": MessageLookupByLibrary.simpleMessage(
            "Current password is incorrect"),
        "customThemes": MessageLookupByLibrary.simpleMessage("Custom Themes"),
        "dark_mode": MessageLookupByLibrary.simpleMessage("Dark Mode"),
        "dark_mode_description":
            MessageLookupByLibrary.simpleMessage("Use dark theme"),
        "data_management":
            MessageLookupByLibrary.simpleMessage("Data Management"),
        "data_management_description": MessageLookupByLibrary.simpleMessage(
            "Manage cloud sync and stored data"),
        "data_saved_successfully":
            MessageLookupByLibrary.simpleMessage("Data saved successfully"),
        "day": MessageLookupByLibrary.simpleMessage("Day"),
        "days": MessageLookupByLibrary.simpleMessage("Days"),
        "daysRemaining": MessageLookupByLibrary.simpleMessage("days remaining"),
        "deleteRecord": MessageLookupByLibrary.simpleMessage("Delete Record"),
        "detailedAnalytics":
            MessageLookupByLibrary.simpleMessage("Detailed Analytics"),
        "dropdown_multi_select":
            MessageLookupByLibrary.simpleMessage("Select From the List"),
        "edit_profile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
        "email": MessageLookupByLibrary.simpleMessage("Email"),
        "email_cannot_be_changed": MessageLookupByLibrary.simpleMessage(
            "Email address cannot be changed"),
        "email_not_verified":
            MessageLookupByLibrary.simpleMessage("Email Not Verified"),
        "english": MessageLookupByLibrary.simpleMessage("English"),
        "enter_confirm_password":
            MessageLookupByLibrary.simpleMessage("Re-enter your new password"),
        "enter_current_password":
            MessageLookupByLibrary.simpleMessage("Enter your current password"),
        "enter_full_name":
            MessageLookupByLibrary.simpleMessage("Enter your full name"),
        "enter_new_password":
            MessageLookupByLibrary.simpleMessage("Enter your new password"),
        "error": MessageLookupByLibrary.simpleMessage("Error"),
        "errorOccurred":
            MessageLookupByLibrary.simpleMessage("An error occurred"),
        "expiresOn": MessageLookupByLibrary.simpleMessage("Expires on"),
        "expiryDate": MessageLookupByLibrary.simpleMessage("Expiry Date"),
        "exportOptions":
            MessageLookupByLibrary.simpleMessage("Report Export Options"),
        "exportPdf": MessageLookupByLibrary.simpleMessage("Export PDF"),
        "exporting": MessageLookupByLibrary.simpleMessage("Exporting..."),
        "extraHours": MessageLookupByLibrary.simpleMessage("Extra Hours"),
        "extra_time_and_currency":
            MessageLookupByLibrary.simpleMessage("Extra Time & Currency"),
        "extra_time_salary_per_hour":
            MessageLookupByLibrary.simpleMessage("Extra Time Per Hour"),
        "free": MessageLookupByLibrary.simpleMessage("Free"),
        "friday": MessageLookupByLibrary.simpleMessage("Friday"),
        "full_name": MessageLookupByLibrary.simpleMessage("Full Name"),
        "get_started": MessageLookupByLibrary.simpleMessage("Get Started"),
        "holidayDays": MessageLookupByLibrary.simpleMessage("Leave Days"),
        "holidays_settings":
            MessageLookupByLibrary.simpleMessage("Holidays Settings"),
        "home_records_title": m3,
        "home_statistics_days_card_label":
            MessageLookupByLibrary.simpleMessage("Working Days"),
        "home_statistics_salary_card_label":
            MessageLookupByLibrary.simpleMessage("Expected Salary"),
        "home_statistics_time_card_label1":
            MessageLookupByLibrary.simpleMessage("Basic Hours"),
        "home_statistics_time_card_label2":
            MessageLookupByLibrary.simpleMessage("Extra Time Hours"),
        "home_statistics_time_card_label3":
            MessageLookupByLibrary.simpleMessage("Total Working Hours"),
        "home_statistics_title": m4,
        "hour": MessageLookupByLibrary.simpleMessage("Hour"),
        "hours": MessageLookupByLibrary.simpleMessage("Hours"),
        "language": MessageLookupByLibrary.simpleMessage("Language"),
        "language_description":
            MessageLookupByLibrary.simpleMessage("Change app language"),
        "light_mode": MessageLookupByLibrary.simpleMessage("Light Mode"),
        "light_mode_description":
            MessageLookupByLibrary.simpleMessage("Use light theme"),
        "loading": MessageLookupByLibrary.simpleMessage("Loading..."),
        "login": MessageLookupByLibrary.simpleMessage("Login"),
        "logout": MessageLookupByLibrary.simpleMessage("Logout"),
        "logout_confirmation": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to logout?"),
        "mainHours": MessageLookupByLibrary.simpleMessage("Main Work Hours"),
        "main_salary_per_hour":
            MessageLookupByLibrary.simpleMessage("Main Salary Per Hour"),
        "manageSubscription":
            MessageLookupByLibrary.simpleMessage("Manage Subscription"),
        "manageSubscriptionNote": MessageLookupByLibrary.simpleMessage(
            "To cancel your subscription, go to Google Play Store > Subscriptions"),
        "monday": MessageLookupByLibrary.simpleMessage("Monday"),
        "month": MessageLookupByLibrary.simpleMessage("Month"),
        "monthly": MessageLookupByLibrary.simpleMessage("Monthly"),
        "name_too_short": MessageLookupByLibrary.simpleMessage(
            "Name must be at least 2 characters"),
        "new_password": MessageLookupByLibrary.simpleMessage("New Password"),
        "new_password_same_as_current": MessageLookupByLibrary.simpleMessage(
            "New password must be different from current password"),
        "next": MessageLookupByLibrary.simpleMessage("Next"),
        "noRecordForThisDay":
            MessageLookupByLibrary.simpleMessage("No record for this day"),
        "noRecords": MessageLookupByLibrary.simpleMessage("No records found"),
        "noShowSummary":
            MessageLookupByLibrary.simpleMessage("No, show summary"),
        "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
        "notifications_description": MessageLookupByLibrary.simpleMessage(
            "Manage notification settings"),
        "notifications_toggle":
            MessageLookupByLibrary.simpleMessage("Notifications"),
        "notifications_toggle_description":
            MessageLookupByLibrary.simpleMessage(
                "Enable or disable app notifications"),
        "onboarding_step1_dropdown_howCalcHistory_hint":
            MessageLookupByLibrary.simpleMessage("Log Method"),
        "onboarding_step1_dropdown_howCalcHistory_option1":
            MessageLookupByLibrary.simpleMessage("Weekly"),
        "onboarding_step1_dropdown_howCalcHistory_option2":
            MessageLookupByLibrary.simpleMessage("Monthly"),
        "onboarding_step1_dropdown_weekBeginningDayOptions_hint":
            MessageLookupByLibrary.simpleMessage("Start Day of the Week"),
        "onboarding_step1_dropdown_workhours_hint":
            MessageLookupByLibrary.simpleMessage("Working Hours"),
        "onboarding_step1_dropdown_workhours_options": m5,
        "onboarding_step1_subtitle": MessageLookupByLibrary.simpleMessage(
            "Define your daily working hours and choose the log method (weekly or monthly). If you choose weekly, select the start day of the week."),
        "onboarding_step1_title": MessageLookupByLibrary.simpleMessage(
            "Set Working Hours and Log Method"),
        "onboarding_step2_dropdown_holiday_hint":
            MessageLookupByLibrary.simpleMessage("Select Days"),
        "onboarding_step2_subtitle": MessageLookupByLibrary.simpleMessage(
            "Select your official holiday.\nYou can add more than one holiday if necessary."),
        "onboarding_step2_title":
            MessageLookupByLibrary.simpleMessage("Determine Holiday Days"),
        "onboarding_step3_dropdown_overtimeRate_hint":
            MessageLookupByLibrary.simpleMessage("Overtime Pay"),
        "onboarding_step3_select_currency":
            MessageLookupByLibrary.simpleMessage("Select Currency"),
        "onboarding_step3_subtitle": MessageLookupByLibrary.simpleMessage(
            "Specify the base wage and overtime wage, and choose the currency you wish to use for calculation."),
        "onboarding_step3_title": MessageLookupByLibrary.simpleMessage(
            "Preparing Basic and Additional Wages"),
        "onboarding_step4_register_button":
            MessageLookupByLibrary.simpleMessage("Login or Create an account"),
        "onboarding_step4_subtitle": MessageLookupByLibrary.simpleMessage(
            "Your data has been successfully set up. You can now start using the app to manage your time and salary. You can also log in or create an account to sync and save your data."),
        "onboarding_step4_title": MessageLookupByLibrary.simpleMessage(
            "You\'re Ready to Get Started"),
        "onboarding_welcomeButton":
            MessageLookupByLibrary.simpleMessage("Start setup"),
        "onboarding_welcomeSubtitle": MessageLookupByLibrary.simpleMessage(
            "Welcome to the Time and Salary Management App"),
        "onboarding_welcomeText": MessageLookupByLibrary.simpleMessage(
            "Easily track your working hours and calculate your salary with precision. Manage vacations and overtime effortlessly—all in one app."),
        "onboarding_welcomeTitle":
            MessageLookupByLibrary.simpleMessage("Chronova"),
        "password_change_info": MessageLookupByLibrary.simpleMessage(
            "For security, you\'ll need to enter your current password to make changes."),
        "password_changed_successfully": MessageLookupByLibrary.simpleMessage(
            "Password changed successfully!"),
        "password_must_be_at_least_6_characters":
            MessageLookupByLibrary.simpleMessage(
                "Password must be at least 6 characters"),
        "password_too_weak": MessageLookupByLibrary.simpleMessage(
            "Password is too weak. Please use a stronger password."),
        "passwords_do_not_match":
            MessageLookupByLibrary.simpleMessage("Passwords do not match"),
        "pdfExport": MessageLookupByLibrary.simpleMessage("PDF Export"),
        "phone": MessageLookupByLibrary.simpleMessage("Phone"),
        "please_confirm_password": MessageLookupByLibrary.simpleMessage(
            "Please confirm your password"),
        "please_enter_current_password": MessageLookupByLibrary.simpleMessage(
            "Please enter your current password"),
        "please_enter_full_name":
            MessageLookupByLibrary.simpleMessage("Please enter your full name"),
        "please_enter_new_password":
            MessageLookupByLibrary.simpleMessage("Please enter a new password"),
        "please_fill_all_fields":
            MessageLookupByLibrary.simpleMessage("Please fill all fields"),
        "please_login_again": MessageLookupByLibrary.simpleMessage(
            "Please sign out and sign in again before changing password"),
        "premium": MessageLookupByLibrary.simpleMessage("Premium"),
        "premiumFeatures":
            MessageLookupByLibrary.simpleMessage("Premium Features"),
        "premiumMonthly":
            MessageLookupByLibrary.simpleMessage("Premium Monthly"),
        "previous": MessageLookupByLibrary.simpleMessage("Previous"),
        "prioritySupport":
            MessageLookupByLibrary.simpleMessage("Priority Support"),
        "privacy_policy":
            MessageLookupByLibrary.simpleMessage("Privacy Policy"),
        "profile": MessageLookupByLibrary.simpleMessage("Profile"),
        "profile_description": MessageLookupByLibrary.simpleMessage(
            "Manage your profile information"),
        "profile_updated_successfully": MessageLookupByLibrary.simpleMessage(
            "Profile updated successfully!"),
        "recordsTitle": MessageLookupByLibrary.simpleMessage("Records"),
        "register": MessageLookupByLibrary.simpleMessage("Register"),
        "replace": MessageLookupByLibrary.simpleMessage("Replace"),
        "restorePurchases":
            MessageLookupByLibrary.simpleMessage("Restore Purchases"),
        "restoring": MessageLookupByLibrary.simpleMessage("Restoring..."),
        "salary": MessageLookupByLibrary.simpleMessage("Salary"),
        "salary_settings":
            MessageLookupByLibrary.simpleMessage("Salary Settings"),
        "saturday": MessageLookupByLibrary.simpleMessage("Saturday"),
        "save": MessageLookupByLibrary.simpleMessage("Save"),
        "save_changes": MessageLookupByLibrary.simpleMessage("Save Changes"),
        "select_language":
            MessageLookupByLibrary.simpleMessage("Select Language"),
        "send_email": MessageLookupByLibrary.simpleMessage("Send Email"),
        "settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "settings_saved_successfully": MessageLookupByLibrary.simpleMessage(
            "Settings saved successfully!"),
        "showDailyDetails": MessageLookupByLibrary.simpleMessage(
            "Would you like to show daily attendance details or just the summary?"),
        "social_media": MessageLookupByLibrary.simpleMessage("Social Media"),
        "startDate": MessageLookupByLibrary.simpleMessage("Start Date"),
        "start_anyway": MessageLookupByLibrary.simpleMessage("Start Anyway"),
        "subscribeToPremium":
            MessageLookupByLibrary.simpleMessage("Subscribe to Premium"),
        "subscription": MessageLookupByLibrary.simpleMessage("Subscription"),
        "subscriptionActive":
            MessageLookupByLibrary.simpleMessage("Premium Active"),
        "subscriptionAutoRenew": MessageLookupByLibrary.simpleMessage(
            "Auto-renews monthly. Cancel anytime."),
        "subscriptionFree": MessageLookupByLibrary.simpleMessage("Free Plan"),
        "subscriptionPurchaseSuccess": MessageLookupByLibrary.simpleMessage(
            "Subscription purchased successfully!"),
        "subscriptionRestoreSuccess": MessageLookupByLibrary.simpleMessage(
            "Purchases restored successfully!"),
        "subscription_expires":
            MessageLookupByLibrary.simpleMessage("Subscription Expires"),
        "subscription_status":
            MessageLookupByLibrary.simpleMessage("Subscription Status"),
        "sunday": MessageLookupByLibrary.simpleMessage("Sunday"),
        "system_mode":
            MessageLookupByLibrary.simpleMessage("Use System Settings"),
        "system_mode_description": MessageLookupByLibrary.simpleMessage(
            "Follow device theme preference"),
        "tap_to_change_photo":
            MessageLookupByLibrary.simpleMessage("Tap to change photo"),
        "terms_of_use": MessageLookupByLibrary.simpleMessage("Terms of Use"),
        "the_check_in": MessageLookupByLibrary.simpleMessage("Check In"),
        "the_check_out": MessageLookupByLibrary.simpleMessage("Check Out"),
        "the_day": MessageLookupByLibrary.simpleMessage("The Day"),
        "the_days": MessageLookupByLibrary.simpleMessage("The Days"),
        "the_hour": MessageLookupByLibrary.simpleMessage("The Hour"),
        "the_hours": MessageLookupByLibrary.simpleMessage("The Hours"),
        "the_month": MessageLookupByLibrary.simpleMessage("The Month"),
        "the_monthly": MessageLookupByLibrary.simpleMessage("The Monthly"),
        "the_total": MessageLookupByLibrary.simpleMessage("The Total"),
        "the_wage": MessageLookupByLibrary.simpleMessage("The Wage"),
        "the_week": MessageLookupByLibrary.simpleMessage("The Week"),
        "the_weekly": MessageLookupByLibrary.simpleMessage("The Weekly"),
        "theme_mode": MessageLookupByLibrary.simpleMessage("Theme Mode"),
        "thursday": MessageLookupByLibrary.simpleMessage("Thursday"),
        "time_and_salary":
            MessageLookupByLibrary.simpleMessage("Time and Salary"),
        "time_and_salary_description": MessageLookupByLibrary.simpleMessage(
            "Manage time and salary information"),
        "timer_screen_check_in_button":
            MessageLookupByLibrary.simpleMessage("Start Work"),
        "timer_screen_check_out_button":
            MessageLookupByLibrary.simpleMessage("End Work"),
        "timer_screen_fixed_salary":
            MessageLookupByLibrary.simpleMessage("Daily Wage"),
        "timer_screen_pause_button":
            MessageLookupByLibrary.simpleMessage("Take a Break"),
        "timer_screen_record_already_exist_dialog_content":
            MessageLookupByLibrary.simpleMessage(
                "Do you want to re-record the check-in time and replace the previous record?"),
        "timer_screen_record_already_exist_dialog_title":
            MessageLookupByLibrary.simpleMessage("Day Already Recorded"),
        "timer_screen_record_its_holiday_dialog_content":
            MessageLookupByLibrary.simpleMessage(
                "This day is marked as a holiday. Do you want to start the timer anyway?"),
        "timer_screen_record_its_holiday_dialog_title":
            MessageLookupByLibrary.simpleMessage("It\'s a Day Off"),
        "timer_screen_resume_button":
            MessageLookupByLibrary.simpleMessage("Resume Work"),
        "timer_screen_timer_check_in_label":
            MessageLookupByLibrary.simpleMessage("Start Time"),
        "timer_screen_timer_check_out_label":
            MessageLookupByLibrary.simpleMessage("End Time"),
        "timer_screen_timer_extra_time_label":
            MessageLookupByLibrary.simpleMessage("Overtime"),
        "timer_screen_timer_target_label":
            MessageLookupByLibrary.simpleMessage("Daily Target"),
        "timer_screen_timer_title":
            MessageLookupByLibrary.simpleMessage("Work Timer"),
        "timer_screen_total_salary":
            MessageLookupByLibrary.simpleMessage("Current Wage"),
        "total": MessageLookupByLibrary.simpleMessage("Total"),
        "totalHours": MessageLookupByLibrary.simpleMessage("Total Hours"),
        "totalSalary": MessageLookupByLibrary.simpleMessage("Total Salary"),
        "tuesday": MessageLookupByLibrary.simpleMessage("Tuesday"),
        "unlimitedCloudSync":
            MessageLookupByLibrary.simpleMessage("Unlimited Cloud Sync"),
        "viewDetails": MessageLookupByLibrary.simpleMessage("View Details"),
        "visit_website": MessageLookupByLibrary.simpleMessage("Visit Website"),
        "wage": MessageLookupByLibrary.simpleMessage("Wage"),
        "website": MessageLookupByLibrary.simpleMessage("Website"),
        "wednesday": MessageLookupByLibrary.simpleMessage("Wednesday"),
        "week": MessageLookupByLibrary.simpleMessage("Week"),
        "weekly": MessageLookupByLibrary.simpleMessage("Weekly"),
        "work_time_settings":
            MessageLookupByLibrary.simpleMessage("Work Time Settings"),
        "yesShowDetails":
            MessageLookupByLibrary.simpleMessage("Yes, show details")
      };
}
