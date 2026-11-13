// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(seconds) => "إعادة الإرسال خلال ${seconds} ث";

  static String m1(email) => "لقد أرسلنا رابط التأكيد إلى\n${email}";

  static String m2(email) =>
      "تم إرسال بريد إعادة تعيين كلمة المرور إلى ${email}";

  static String m3(period) => "ايام العمل هذا ${period}";

  static String m4(period) => "احصائيات سريعة عن ${period} الحالي";

  static String m5(count) => "${count} ساعات";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "about_app": MessageLookupByLibrary.simpleMessage("عن التطبيق"),
        "about_app_description":
            MessageLookupByLibrary.simpleMessage("معلومات عن التطبيق"),
        "absentDays": MessageLookupByLibrary.simpleMessage("عدد أيام الغياب"),
        "account_created":
            MessageLookupByLibrary.simpleMessage("تاريخ إنشاء الحساب"),
        "account_information":
            MessageLookupByLibrary.simpleMessage("معلومات الحساب"),
        "actions": MessageLookupByLibrary.simpleMessage("الإجراءات"),
        "advancedNotifications":
            MessageLookupByLibrary.simpleMessage("إشعارات متقدمة"),
        "app_version": MessageLookupByLibrary.simpleMessage("إصدار التطبيق"),
        "appearance": MessageLookupByLibrary.simpleMessage("المظهر"),
        "appearance_description":
            MessageLookupByLibrary.simpleMessage("إدارة السمة والمظهر"),
        "arabic": MessageLookupByLibrary.simpleMessage("العربية"),
        "attendanceDays":
            MessageLookupByLibrary.simpleMessage("عدد أيام الحضور"),
        "auth_change_password_button":
            MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
        "auth_change_password_confirm_hint":
            MessageLookupByLibrary.simpleMessage(
                "أعد إدخال كلمة المرور الجديدة"),
        "auth_change_password_confirm_label":
            MessageLookupByLibrary.simpleMessage("تأكيد كلمة المرور الجديدة"),
        "auth_change_password_current_hint":
            MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور الحالية"),
        "auth_change_password_current_label":
            MessageLookupByLibrary.simpleMessage("كلمة المرور الحالية"),
        "auth_change_password_heading":
            MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
        "auth_change_password_new_hint":
            MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور الجديدة"),
        "auth_change_password_new_label":
            MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
        "auth_change_password_subtitle": MessageLookupByLibrary.simpleMessage(
            "أدخل كلمة المرور الحالية واختر واحدة جديدة"),
        "auth_change_password_success":
            MessageLookupByLibrary.simpleMessage("تم تغيير كلمة المرور بنجاح!"),
        "auth_change_password_tip1":
            MessageLookupByLibrary.simpleMessage("استخدم 8 أحرف على الأقل"),
        "auth_change_password_tip2": MessageLookupByLibrary.simpleMessage(
            "اخلط بين الأحرف الكبيرة والصغيرة"),
        "auth_change_password_tip3":
            MessageLookupByLibrary.simpleMessage("أضف أرقاماً ورموزاً"),
        "auth_change_password_tip4":
            MessageLookupByLibrary.simpleMessage("تجنب الكلمات الشائعة"),
        "auth_change_password_tips_title":
            MessageLookupByLibrary.simpleMessage("نصائح لكلمة المرور"),
        "auth_change_password_title":
            MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
        "auth_email_verification_auto_check":
            MessageLookupByLibrary.simpleMessage(
                "نحن نتحقق تلقائياً من حالة التأكيد كل 3 ثوانٍ"),
        "auth_email_verification_checking":
            MessageLookupByLibrary.simpleMessage(
                "جارٍ التحقق من حالة التأكيد..."),
        "auth_email_verification_heading": MessageLookupByLibrary.simpleMessage(
            "تأكيد عنوان بريدك الإلكتروني"),
        "auth_email_verification_help": MessageLookupByLibrary.simpleMessage(
            "لم تستلم البريد؟ تحقق من مجلد الرسائل غير المرغوب فيها."),
        "auth_email_verification_manual_check":
            MessageLookupByLibrary.simpleMessage("لقد أكدت بريدي الإلكتروني"),
        "auth_email_verification_resend":
            MessageLookupByLibrary.simpleMessage("إعادة إرسال بريد التأكيد"),
        "auth_email_verification_resend_countdown": m0,
        "auth_email_verification_sent": MessageLookupByLibrary.simpleMessage(
            "تم إرسال بريد التأكيد! تحقق من بريدك."),
        "auth_email_verification_sign_out":
            MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
        "auth_email_verification_step1":
            MessageLookupByLibrary.simpleMessage("1. تحقق من بريدك الإلكتروني"),
        "auth_email_verification_step2":
            MessageLookupByLibrary.simpleMessage("2. اضغط على رابط التأكيد"),
        "auth_email_verification_step3":
            MessageLookupByLibrary.simpleMessage("3. ارجع إلى التطبيق"),
        "auth_email_verification_subtitle": m1,
        "auth_email_verification_success": MessageLookupByLibrary.simpleMessage(
            "تم تأكيد البريد الإلكتروني بنجاح!"),
        "auth_email_verification_title":
            MessageLookupByLibrary.simpleMessage("تأكيد البريد الإلكتروني"),
        "auth_error_confirm_password_required":
            MessageLookupByLibrary.simpleMessage(
                "الرجاء تأكيد كلمة المرور الجديدة"),
        "auth_error_current_password_required":
            MessageLookupByLibrary.simpleMessage(
                "الرجاء إدخال كلمة المرور الحالية"),
        "auth_error_current_password_wrong":
            MessageLookupByLibrary.simpleMessage(
                "كلمة المرور الحالية غير صحيحة"),
        "auth_error_email_in_use": MessageLookupByLibrary.simpleMessage(
            "هذا البريد الإلكتروني مسجل بالفعل."),
        "auth_error_email_invalid": MessageLookupByLibrary.simpleMessage(
            "أدخل بريداً إلكترونياً صحيحاً"),
        "auth_error_email_required":
            MessageLookupByLibrary.simpleMessage("البريد الإلكتروني مطلوب"),
        "auth_error_full_name_length": MessageLookupByLibrary.simpleMessage(
            "الاسم الكامل يجب أن يحتوي على 2 أحرف على الأقل"),
        "auth_error_full_name_required":
            MessageLookupByLibrary.simpleMessage("الاسم الكامل مطلوب"),
        "auth_error_generic":
            MessageLookupByLibrary.simpleMessage("حدث خطأ. حاول مرة أخرى."),
        "auth_error_invalid_email": MessageLookupByLibrary.simpleMessage(
            "عنوان بريد إلكتروني غير صحيح."),
        "auth_error_network": MessageLookupByLibrary.simpleMessage(
            "خطأ في الشبكة. تحقق من اتصالك."),
        "auth_error_new_password_required":
            MessageLookupByLibrary.simpleMessage(
                "الرجاء إدخال كلمة مرور جديدة"),
        "auth_error_new_password_same": MessageLookupByLibrary.simpleMessage(
            "يجب أن تكون كلمة المرور الجديدة مختلفة عن الحالية"),
        "auth_error_new_password_weak": MessageLookupByLibrary.simpleMessage(
            "يجب أن تكون كلمة المرور 6 أحرف على الأقل"),
        "auth_error_password_required":
            MessageLookupByLibrary.simpleMessage("كلمة المرور مطلوبة"),
        "auth_error_password_weak": MessageLookupByLibrary.simpleMessage(
            "يجب أن تكون كلمة المرور 6 أحرف على الأقل"),
        "auth_error_passwords_not_match":
            MessageLookupByLibrary.simpleMessage("كلمات المرور غير متطابقة"),
        "auth_error_requires_recent_login":
            MessageLookupByLibrary.simpleMessage(
                "الرجاء تسجيل الخروج ثم الدخول مرة أخرى قبل تغيير كلمة المرور"),
        "auth_error_too_many_requests": MessageLookupByLibrary.simpleMessage(
            "محاولات كثيرة جداً. حاول مرة أخرى لاحقاً."),
        "auth_error_user_not_found": MessageLookupByLibrary.simpleMessage(
            "المستخدم غير موجود. تحقق من بريدك الإلكتروني وحاول مرة أخرى."),
        "auth_error_weak_password": MessageLookupByLibrary.simpleMessage(
            "كلمة المرور ضعيفة جداً. استخدم كلمة مرور أقوى."),
        "auth_error_wrong_password": MessageLookupByLibrary.simpleMessage(
            "كلمة مرور غير صحيحة. حاول مرة أخرى."),
        "auth_forgot_password_back":
            MessageLookupByLibrary.simpleMessage("العودة لتسجيل الدخول"),
        "auth_forgot_password_button":
            MessageLookupByLibrary.simpleMessage("إرسال رابط إعادة التعيين"),
        "auth_forgot_password_email_hint":
            MessageLookupByLibrary.simpleMessage("أدخل بريدك الإلكتروني"),
        "auth_forgot_password_email_label":
            MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
        "auth_forgot_password_heading":
            MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور؟"),
        "auth_forgot_password_help": MessageLookupByLibrary.simpleMessage(
            "لم تستلم البريد؟ تحقق من مجلد الرسائل غير المرغوب فيها أو حاول مرة أخرى."),
        "auth_forgot_password_info_title":
            MessageLookupByLibrary.simpleMessage("ماذا سيحدث بعد ذلك؟"),
        "auth_forgot_password_step1":
            MessageLookupByLibrary.simpleMessage("1. تحقق من بريدك الإلكتروني"),
        "auth_forgot_password_step2": MessageLookupByLibrary.simpleMessage(
            "2. اضغط على رابط إعادة التعيين"),
        "auth_forgot_password_step3":
            MessageLookupByLibrary.simpleMessage("3. أدخل كلمة المرور الجديدة"),
        "auth_forgot_password_step4": MessageLookupByLibrary.simpleMessage(
            "4. سجل الدخول بكلمة المرور الجديدة"),
        "auth_forgot_password_subtitle": MessageLookupByLibrary.simpleMessage(
            "لا تقلق! أدخل بريدك الإلكتروني وسنرسل لك رابط لإعادة تعيين كلمة المرور."),
        "auth_forgot_password_success": m2,
        "auth_forgot_password_title":
            MessageLookupByLibrary.simpleMessage("إعادة تعيين كلمة المرور"),
        "auth_sign_in_button":
            MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
        "auth_sign_in_email_hint":
            MessageLookupByLibrary.simpleMessage("أدخل بريدك الإلكتروني"),
        "auth_sign_in_email_label":
            MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
        "auth_sign_in_forgot_password":
            MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور؟"),
        "auth_sign_in_google":
            MessageLookupByLibrary.simpleMessage("تسجيل الدخول بواسطة جوجل"),
        "auth_sign_in_no_account":
            MessageLookupByLibrary.simpleMessage("ليس لديك حساب؟ "),
        "auth_sign_in_or": MessageLookupByLibrary.simpleMessage("أو"),
        "auth_sign_in_password_hint":
            MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور"),
        "auth_sign_in_password_label":
            MessageLookupByLibrary.simpleMessage("كلمة المرور"),
        "auth_sign_in_sign_up":
            MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
        "auth_sign_in_subtitle": MessageLookupByLibrary.simpleMessage(
            "سجّل دخولك وتابع ساعات شغلك."),
        "auth_sign_in_success":
            MessageLookupByLibrary.simpleMessage("تم تسجيل الدخول بنجاح!"),
        "auth_sign_in_title":
            MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
        "auth_sign_in_welcome":
            MessageLookupByLibrary.simpleMessage("مرحباً بعودتك!"),
        "auth_sign_up_button":
            MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
        "auth_sign_up_confirm_password_hint":
            MessageLookupByLibrary.simpleMessage("أعد إدخال كلمة المرور"),
        "auth_sign_up_confirm_password_label":
            MessageLookupByLibrary.simpleMessage("تأكيد كلمة المرور"),
        "auth_sign_up_email_hint":
            MessageLookupByLibrary.simpleMessage("أدخل بريدك الإلكتروني"),
        "auth_sign_up_email_label":
            MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
        "auth_sign_up_full_name_hint":
            MessageLookupByLibrary.simpleMessage("أدخل اسمك الكامل"),
        "auth_sign_up_full_name_label":
            MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
        "auth_sign_up_google":
            MessageLookupByLibrary.simpleMessage("التسجيل بواسطة جوجل"),
        "auth_sign_up_have_account":
            MessageLookupByLibrary.simpleMessage("لديك حساب بالفعل؟ "),
        "auth_sign_up_or": MessageLookupByLibrary.simpleMessage("أو"),
        "auth_sign_up_password_hint":
            MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور"),
        "auth_sign_up_password_label":
            MessageLookupByLibrary.simpleMessage("كلمة المرور"),
        "auth_sign_up_sign_in":
            MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
        "auth_sign_up_subtitle":
            MessageLookupByLibrary.simpleMessage("أنشئ حساباً للبدء"),
        "auth_sign_up_success":
            MessageLookupByLibrary.simpleMessage("تم إنشاء الحساب بنجاح!"),
        "auth_sign_up_title":
            MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
        "auth_sign_up_welcome":
            MessageLookupByLibrary.simpleMessage("إنشاء حساب جديد"),
        "autoRenew": MessageLookupByLibrary.simpleMessage("التجديد التلقائي"),
        "bottom_navigation_history":
            MessageLookupByLibrary.simpleMessage("السجلات"),
        "bottom_navigation_home":
            MessageLookupByLibrary.simpleMessage("الرئيسية"),
        "bottom_navigation_settings":
            MessageLookupByLibrary.simpleMessage("الاعدادات"),
        "bottom_navigation_timer":
            MessageLookupByLibrary.simpleMessage("عداد العمل"),
        "call_us": MessageLookupByLibrary.simpleMessage("اتصل بنا"),
        "cancel": MessageLookupByLibrary.simpleMessage("الغاء"),
        "change_password":
            MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
        "changes_saved":
            MessageLookupByLibrary.simpleMessage("تم حفظ التغييرات"),
        "check_in": MessageLookupByLibrary.simpleMessage("حضور"),
        "check_out": MessageLookupByLibrary.simpleMessage("انصراف"),
        "confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
        "confirm_new_password":
            MessageLookupByLibrary.simpleMessage("تأكيد كلمة المرور الجديدة"),
        "contact_us": MessageLookupByLibrary.simpleMessage("تواصل معنا"),
        "contact_us_description": MessageLookupByLibrary.simpleMessage(
            "نحن نحب أن نسمع منك! إذا كان لديك أي أسئلة أو اقتراحات أو ملاحظات، لا تتردد في التواصل معنا."),
        "create_account": MessageLookupByLibrary.simpleMessage("انشاء حساب"),
        "currency": MessageLookupByLibrary.simpleMessage("العملة"),
        "current_password":
            MessageLookupByLibrary.simpleMessage("كلمة المرور الحالية"),
        "current_password_incorrect": MessageLookupByLibrary.simpleMessage(
            "كلمة المرور الحالية غير صحيحة"),
        "customThemes": MessageLookupByLibrary.simpleMessage("سمات مخصصة"),
        "dark_mode": MessageLookupByLibrary.simpleMessage("الوضع الداكن"),
        "dark_mode_description":
            MessageLookupByLibrary.simpleMessage("استخدام المظهر الداكن"),
        "data_management":
            MessageLookupByLibrary.simpleMessage("إدارة البيانات"),
        "data_management_description": MessageLookupByLibrary.simpleMessage(
            "إدارة المزامنة السحابية والبيانات المخزنة"),
        "data_saved_successfully":
            MessageLookupByLibrary.simpleMessage("تم حفظ البيانات بنجاح"),
        "day": MessageLookupByLibrary.simpleMessage("يوم"),
        "days": MessageLookupByLibrary.simpleMessage("ايام"),
        "daysRemaining": MessageLookupByLibrary.simpleMessage("يوم متبقي"),
        "deleteRecord": MessageLookupByLibrary.simpleMessage("حذف السجل"),
        "detailedAnalytics":
            MessageLookupByLibrary.simpleMessage("تحليلات تفصيلية"),
        "dropdown_multi_select":
            MessageLookupByLibrary.simpleMessage("اختر من القائمة"),
        "edit_profile":
            MessageLookupByLibrary.simpleMessage("تعديل الملف الشخصي"),
        "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
        "email_cannot_be_changed": MessageLookupByLibrary.simpleMessage(
            "لا يمكن تغيير عنوان البريد الإلكتروني"),
        "email_not_verified":
            MessageLookupByLibrary.simpleMessage("البريد الإلكتروني غير مؤكد"),
        "english": MessageLookupByLibrary.simpleMessage("English"),
        "enter_confirm_password": MessageLookupByLibrary.simpleMessage(
            "أعد إدخال كلمة المرور الجديدة"),
        "enter_current_password":
            MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور الحالية"),
        "enter_full_name":
            MessageLookupByLibrary.simpleMessage("أدخل اسمك الكامل"),
        "enter_new_password":
            MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور الجديدة"),
        "error": MessageLookupByLibrary.simpleMessage("خطأ"),
        "errorOccurred": MessageLookupByLibrary.simpleMessage("حدث خطأ ما"),
        "expiresOn": MessageLookupByLibrary.simpleMessage("ينتهي في"),
        "expiryDate": MessageLookupByLibrary.simpleMessage("تاريخ الانتهاء"),
        "exportOptions":
            MessageLookupByLibrary.simpleMessage("خيارات تصدير التقرير"),
        "exportPdf": MessageLookupByLibrary.simpleMessage("استخراج PDF"),
        "exporting": MessageLookupByLibrary.simpleMessage("جاري التصدير..."),
        "extraHours":
            MessageLookupByLibrary.simpleMessage("عدد الساعات الإضافية"),
        "extra_time_and_currency":
            MessageLookupByLibrary.simpleMessage("الوقت الإضافي والعملة"),
        "extra_time_salary_per_hour":
            MessageLookupByLibrary.simpleMessage("راتب الساعة الإضافية"),
        "free": MessageLookupByLibrary.simpleMessage("مجاني"),
        "friday": MessageLookupByLibrary.simpleMessage("الجمعة"),
        "full_name": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
        "get_started": MessageLookupByLibrary.simpleMessage("ابدأ الآن"),
        "holidayDays": MessageLookupByLibrary.simpleMessage("عدد أيام العطلة"),
        "holidays_settings":
            MessageLookupByLibrary.simpleMessage("إعدادات أيام العطلة"),
        "home_records_title": m3,
        "home_statistics_days_card_label":
            MessageLookupByLibrary.simpleMessage("عدد ايام العمل"),
        "home_statistics_salary_card_label":
            MessageLookupByLibrary.simpleMessage("المرتب المتوقع"),
        "home_statistics_time_card_label1":
            MessageLookupByLibrary.simpleMessage("الساعات الاساسية"),
        "home_statistics_time_card_label2":
            MessageLookupByLibrary.simpleMessage("الساعات الأضافية"),
        "home_statistics_time_card_label3":
            MessageLookupByLibrary.simpleMessage("مجموع عدد الساعات"),
        "home_statistics_title": m4,
        "hour": MessageLookupByLibrary.simpleMessage("ساعة"),
        "hours": MessageLookupByLibrary.simpleMessage("ساعات"),
        "language": MessageLookupByLibrary.simpleMessage("اللغة"),
        "language_description":
            MessageLookupByLibrary.simpleMessage("تغيير لغة التطبيق"),
        "light_mode": MessageLookupByLibrary.simpleMessage("الوضع الفاتح"),
        "light_mode_description":
            MessageLookupByLibrary.simpleMessage("استخدام المظهر الفاتح"),
        "loading": MessageLookupByLibrary.simpleMessage("جاري التحميل..."),
        "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
        "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
        "logout_confirmation": MessageLookupByLibrary.simpleMessage(
            "هل أنت متأكد من تسجيل الخروج؟"),
        "mainHours":
            MessageLookupByLibrary.simpleMessage("عدد الساعات الأساسية"),
        "main_salary_per_hour":
            MessageLookupByLibrary.simpleMessage("الراتب الأساسي بالساعة"),
        "manageSubscription":
            MessageLookupByLibrary.simpleMessage("إدارة الاشتراك"),
        "manageSubscriptionNote": MessageLookupByLibrary.simpleMessage(
            "لإلغاء اشتراكك، انتقل إلى متجر Google Play > الاشتراكات"),
        "monday": MessageLookupByLibrary.simpleMessage("الإثنين"),
        "month": MessageLookupByLibrary.simpleMessage("شهر"),
        "monthly": MessageLookupByLibrary.simpleMessage("شهري"),
        "name_too_short": MessageLookupByLibrary.simpleMessage(
            "يجب أن يحتوي الاسم على حرفين على الأقل"),
        "new_password":
            MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
        "new_password_same_as_current": MessageLookupByLibrary.simpleMessage(
            "يجب أن تكون كلمة المرور الجديدة مختلفة عن الحالية"),
        "next": MessageLookupByLibrary.simpleMessage("التالي"),
        "noRecordForThisDay":
            MessageLookupByLibrary.simpleMessage("لا يوجد سجل لهذا اليوم"),
        "noRecords": MessageLookupByLibrary.simpleMessage("لا توجد سجلات"),
        "noShowSummary": MessageLookupByLibrary.simpleMessage("لا، عرض الملخص"),
        "notifications": MessageLookupByLibrary.simpleMessage("الإشعارات"),
        "notifications_description":
            MessageLookupByLibrary.simpleMessage("إدارة إعدادات الإشعارات"),
        "notifications_toggle":
            MessageLookupByLibrary.simpleMessage("الإشعارات"),
        "notifications_toggle_description":
            MessageLookupByLibrary.simpleMessage(
                "تشغيل أو إيقاف إشعارات التطبيق"),
        "onboarding_step1_dropdown_howCalcHistory_hint":
            MessageLookupByLibrary.simpleMessage("طريقة حساب السجل"),
        "onboarding_step1_dropdown_howCalcHistory_option1":
            MessageLookupByLibrary.simpleMessage("اسبوعي"),
        "onboarding_step1_dropdown_howCalcHistory_option2":
            MessageLookupByLibrary.simpleMessage("شهري"),
        "onboarding_step1_dropdown_weekBeginningDayOptions_hint":
            MessageLookupByLibrary.simpleMessage("يوم بداية الأسبوع"),
        "onboarding_step1_dropdown_workhours_hint":
            MessageLookupByLibrary.simpleMessage("عدد ساعات العمل"),
        "onboarding_step1_dropdown_workhours_options": m5,
        "onboarding_step1_subtitle": MessageLookupByLibrary.simpleMessage(
            "حدد ساعات عملك الأساسية يوميًا، واختر طريقة حساب السجل (أسبوعي أو شهري). إذا اخترت الحساب الأسبوعي، قم بتحديد يوم بداية الأسبوع."),
        "onboarding_step1_title": MessageLookupByLibrary.simpleMessage(
            "إعداد ساعات العمل وطريقة السجل"),
        "onboarding_step2_dropdown_holiday_hint":
            MessageLookupByLibrary.simpleMessage("حدد الأيام"),
        "onboarding_step2_subtitle": MessageLookupByLibrary.simpleMessage(
            "قم بتحديد يوم العطلة الرسمي الخاص بك\nيمكنك إضافة أكثر من يوم إجازة إذا لزم الأمر. "),
        "onboarding_step2_title":
            MessageLookupByLibrary.simpleMessage("تحديد أيام العطلة"),
        "onboarding_step3_dropdown_overtimeRate_hint":
            MessageLookupByLibrary.simpleMessage("اجر الساعة الإضافية"),
        "onboarding_step3_select_currency":
            MessageLookupByLibrary.simpleMessage("اختر العملة"),
        "onboarding_step3_subtitle": MessageLookupByLibrary.simpleMessage(
            "حدد الأجر الأساسي وأجر الساعة الإضافية، واختر العملة التي ترغب باستخدامها في الحساب."),
        "onboarding_step3_title": MessageLookupByLibrary.simpleMessage(
            "إعداد الأجر الأساسي والإضافي"),
        "onboarding_step4_register_button":
            MessageLookupByLibrary.simpleMessage("تسجيل الدخول أو إنشاء حساب"),
        "onboarding_step4_subtitle": MessageLookupByLibrary.simpleMessage(
            "تم إعداد بياناتك بنجاح. يمكنك الآن البدء في استخدام التطبيق لإدارة وقتك وراتبك. يمكنك أيضًا تسجيل الدخول أو إنشاء حساب لمزامنة بياناتك وحفظها."),
        "onboarding_step4_title":
            MessageLookupByLibrary.simpleMessage("أنت جاهز للبدء"),
        "onboarding_welcomeButton":
            MessageLookupByLibrary.simpleMessage("ابدأ الإعداد"),
        "onboarding_welcomeSubtitle": MessageLookupByLibrary.simpleMessage(
            "مرحبًا بك في تطبيق إدارة\nالوقت والراتب"),
        "onboarding_welcomeText": MessageLookupByLibrary.simpleMessage(
            "يساعدك هذا التطبيق على تتبّع ساعات عملك وحساب راتبك بدقة، مع تنظيم الإجازات والوقت الإضافي بسهولة."),
        "onboarding_welcomeTitle":
            MessageLookupByLibrary.simpleMessage("كرنوفا"),
        "password_change_info": MessageLookupByLibrary.simpleMessage(
            "لأسباب أمنية، ستحتاج إلى إدخال كلمة المرور الحالية لإجراء التغييرات."),
        "password_changed_successfully":
            MessageLookupByLibrary.simpleMessage("تم تغيير كلمة المرور بنجاح!"),
        "password_must_be_at_least_6_characters":
            MessageLookupByLibrary.simpleMessage(
                "يجب أن تحتوي كلمة المرور على 6 أحرف على الأقل"),
        "password_too_weak": MessageLookupByLibrary.simpleMessage(
            "كلمة المرور ضعيفة جداً. الرجاء استخدام كلمة مرور أقوى."),
        "passwords_do_not_match":
            MessageLookupByLibrary.simpleMessage("كلمات المرور غير متطابقة"),
        "pdfExport": MessageLookupByLibrary.simpleMessage("تصدير PDF"),
        "phone": MessageLookupByLibrary.simpleMessage("الهاتف"),
        "please_confirm_password":
            MessageLookupByLibrary.simpleMessage("الرجاء تأكيد كلمة المرور"),
        "please_enter_current_password": MessageLookupByLibrary.simpleMessage(
            "الرجاء إدخال كلمة المرور الحالية"),
        "please_enter_full_name":
            MessageLookupByLibrary.simpleMessage("الرجاء إدخال اسمك الكامل"),
        "please_enter_new_password": MessageLookupByLibrary.simpleMessage(
            "الرجاء إدخال كلمة مرور جديدة"),
        "please_fill_all_fields":
            MessageLookupByLibrary.simpleMessage("يرجى تعبئة جميع الحقول"),
        "please_login_again": MessageLookupByLibrary.simpleMessage(
            "الرجاء تسجيل الخروج ثم الدخول مرة أخرى قبل تغيير كلمة المرور"),
        "premium": MessageLookupByLibrary.simpleMessage("مميز"),
        "premiumFeatures":
            MessageLookupByLibrary.simpleMessage("الميزات المميزة"),
        "premiumMonthly":
            MessageLookupByLibrary.simpleMessage("الاشتراك المميز الشهري"),
        "previous": MessageLookupByLibrary.simpleMessage("السابق"),
        "prioritySupport":
            MessageLookupByLibrary.simpleMessage("دعم ذو أولوية"),
        "privacy_policy":
            MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
        "profile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
        "profile_description":
            MessageLookupByLibrary.simpleMessage("إدارة معلومات ملفك الشخصي"),
        "profile_updated_successfully": MessageLookupByLibrary.simpleMessage(
            "تم تحديث الملف الشخصي بنجاح!"),
        "recordsTitle": MessageLookupByLibrary.simpleMessage("السجلات"),
        "register": MessageLookupByLibrary.simpleMessage("تسجيل"),
        "replace": MessageLookupByLibrary.simpleMessage("استبدال"),
        "restorePurchases":
            MessageLookupByLibrary.simpleMessage("استعادة المشتريات"),
        "restoring": MessageLookupByLibrary.simpleMessage("جاري الاستعادة..."),
        "salary": MessageLookupByLibrary.simpleMessage("الراتب"),
        "salary_settings":
            MessageLookupByLibrary.simpleMessage("إعدادات الراتب"),
        "saturday": MessageLookupByLibrary.simpleMessage("السبت"),
        "save": MessageLookupByLibrary.simpleMessage("حفظ"),
        "save_changes": MessageLookupByLibrary.simpleMessage("حفظ التغييرات"),
        "select_language": MessageLookupByLibrary.simpleMessage("اختر اللغة"),
        "send_email":
            MessageLookupByLibrary.simpleMessage("إرسال بريد إلكتروني"),
        "settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
        "settings_saved_successfully":
            MessageLookupByLibrary.simpleMessage("تم حفظ الإعدادات بنجاح!"),
        "showDailyDetails": MessageLookupByLibrary.simpleMessage(
            "هل ترغب في عرض تفاصيل الحضور اليومية أم الاكتفاء بالملخص؟"),
        "social_media":
            MessageLookupByLibrary.simpleMessage("وسائل التواصل الاجتماعي"),
        "startDate": MessageLookupByLibrary.simpleMessage("تاريخ البدء"),
        "start_anyway": MessageLookupByLibrary.simpleMessage("بدء على أي حال"),
        "subscribeToPremium":
            MessageLookupByLibrary.simpleMessage("الاشتراك في الخطة المميزة"),
        "subscription": MessageLookupByLibrary.simpleMessage("الاشتراك"),
        "subscriptionActive":
            MessageLookupByLibrary.simpleMessage("الاشتراك المميز نشط"),
        "subscriptionAutoRenew": MessageLookupByLibrary.simpleMessage(
            "يتجدد تلقائياً شهرياً. يمكن الإلغاء في أي وقت."),
        "subscriptionFree":
            MessageLookupByLibrary.simpleMessage("الخطة المجانية"),
        "subscriptionPurchaseSuccess":
            MessageLookupByLibrary.simpleMessage("تم شراء الاشتراك بنجاح!"),
        "subscriptionRestoreSuccess":
            MessageLookupByLibrary.simpleMessage("تم استعادة المشتريات بنجاح!"),
        "subscription_expires":
            MessageLookupByLibrary.simpleMessage("ينتهي الاشتراك في"),
        "subscription_status":
            MessageLookupByLibrary.simpleMessage("حالة الاشتراك"),
        "sunday": MessageLookupByLibrary.simpleMessage("الأحد"),
        "system_mode":
            MessageLookupByLibrary.simpleMessage("استخدام إعدادات النظام"),
        "system_mode_description":
            MessageLookupByLibrary.simpleMessage("متابعة تفضيلات مظهر الجهاز"),
        "tap_to_change_photo":
            MessageLookupByLibrary.simpleMessage("اضغط لتغيير الصورة"),
        "terms_of_use": MessageLookupByLibrary.simpleMessage("شروط الاستخدام"),
        "the_check_in": MessageLookupByLibrary.simpleMessage("الحضور"),
        "the_check_out": MessageLookupByLibrary.simpleMessage("الانصراف"),
        "the_day": MessageLookupByLibrary.simpleMessage("اليوم"),
        "the_days": MessageLookupByLibrary.simpleMessage("الايام"),
        "the_hour": MessageLookupByLibrary.simpleMessage("الساعة"),
        "the_hours": MessageLookupByLibrary.simpleMessage("الساعات"),
        "the_month": MessageLookupByLibrary.simpleMessage("الشهر"),
        "the_monthly": MessageLookupByLibrary.simpleMessage("الشهري"),
        "the_total": MessageLookupByLibrary.simpleMessage("المجموع"),
        "the_wage": MessageLookupByLibrary.simpleMessage("الأجر"),
        "the_week": MessageLookupByLibrary.simpleMessage("الاسبوع"),
        "the_weekly": MessageLookupByLibrary.simpleMessage("الاسبوعي"),
        "theme_mode": MessageLookupByLibrary.simpleMessage("وضع المظهر"),
        "thursday": MessageLookupByLibrary.simpleMessage("الخميس"),
        "time_and_salary":
            MessageLookupByLibrary.simpleMessage("الوقت والراتب"),
        "time_and_salary_description":
            MessageLookupByLibrary.simpleMessage("إدارة معلومات الوقت والراتب"),
        "timer_screen_check_in_button":
            MessageLookupByLibrary.simpleMessage("حضور العمل"),
        "timer_screen_check_out_button":
            MessageLookupByLibrary.simpleMessage("الانصراف"),
        "timer_screen_fixed_salary":
            MessageLookupByLibrary.simpleMessage("الأجر اليومي"),
        "timer_screen_pause_button":
            MessageLookupByLibrary.simpleMessage("استراحة"),
        "timer_screen_record_already_exist_dialog_content":
            MessageLookupByLibrary.simpleMessage(
                "هل تريد إعادة تسجيل وقت الحضور واستبدال السجل السابق؟"),
        "timer_screen_record_already_exist_dialog_title":
            MessageLookupByLibrary.simpleMessage("اليوم مسجل بالفعل"),
        "timer_screen_record_its_holiday_dialog_content":
            MessageLookupByLibrary.simpleMessage(
                "اليوم محدد كإجازة في الإعدادات.\nهل ترغب في بدء العداد رغم ذلك؟"),
        "timer_screen_record_its_holiday_dialog_title":
            MessageLookupByLibrary.simpleMessage("اليوم يوم عطلة"),
        "timer_screen_resume_button":
            MessageLookupByLibrary.simpleMessage("استئناف العمل"),
        "timer_screen_timer_check_in_label":
            MessageLookupByLibrary.simpleMessage("وقت الحضور"),
        "timer_screen_timer_check_out_label":
            MessageLookupByLibrary.simpleMessage("وقت الانصراف"),
        "timer_screen_timer_extra_time_label":
            MessageLookupByLibrary.simpleMessage("الوقت الإضافي"),
        "timer_screen_timer_target_label":
            MessageLookupByLibrary.simpleMessage("الهدف اليومي"),
        "timer_screen_timer_title":
            MessageLookupByLibrary.simpleMessage("عداد العمل"),
        "timer_screen_total_salary":
            MessageLookupByLibrary.simpleMessage("الأجر الحالي"),
        "total": MessageLookupByLibrary.simpleMessage("مجموع"),
        "totalHours": MessageLookupByLibrary.simpleMessage("مجموع الساعات"),
        "totalSalary": MessageLookupByLibrary.simpleMessage("مجموع المرتب"),
        "tuesday": MessageLookupByLibrary.simpleMessage("الثلاثاء"),
        "unlimitedCloudSync":
            MessageLookupByLibrary.simpleMessage("مزامنة سحابية غير محدودة"),
        "viewDetails": MessageLookupByLibrary.simpleMessage("عرض التفاصيل"),
        "visit_website": MessageLookupByLibrary.simpleMessage("زيارة الموقع"),
        "wage": MessageLookupByLibrary.simpleMessage("أجر"),
        "website": MessageLookupByLibrary.simpleMessage("الموقع الإلكتروني"),
        "wednesday": MessageLookupByLibrary.simpleMessage("الأربعاء"),
        "week": MessageLookupByLibrary.simpleMessage("اسبوع"),
        "weekly": MessageLookupByLibrary.simpleMessage("اسبوعي"),
        "work_time_settings":
            MessageLookupByLibrary.simpleMessage("إعدادات وقت العمل"),
        "yesShowDetails":
            MessageLookupByLibrary.simpleMessage("نعم، عرض التفاصيل")
      };
}
