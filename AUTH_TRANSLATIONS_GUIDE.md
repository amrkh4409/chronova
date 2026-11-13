# 🌍 Authentication Translations - English & Arabic

## ✅ **Translation Keys to Add**

Add these translations to your `intl_en.arb` and `intl_ar.arb` files.

---

## 📝 **English Translations (intl_en.arb)**

Add these at the end of your `intl_en.arb` file (before the closing `}`):

```json
  "auth_sign_in_title": "Sign In",
  "auth_sign_in_welcome": "Welcome Back!",
  "auth_sign_in_subtitle": "Sign in to your account to continue",
  "auth_sign_in_email_label": "Email",
  "auth_sign_in_email_hint": "Enter your email",
  "auth_sign_in_password_label": "Password",
  "auth_sign_in_password_hint": "Enter your password",
  "auth_sign_in_forgot_password": "Forgot Password?",
  "auth_sign_in_button": "Sign In",
  "auth_sign_in_or": "OR",
  "auth_sign_in_google": "Sign in with Google",
  "auth_sign_in_no_account": "Don't have an account? ",
  "auth_sign_in_sign_up": "Sign Up",
  "auth_sign_in_success": "Signed in successfully!",

  "auth_sign_up_title": "Sign Up",
  "auth_sign_up_welcome": "Create Account",
  "auth_sign_up_subtitle": "Sign up to get started",
  "auth_sign_up_full_name_label": "Full Name",
  "auth_sign_up_full_name_hint": "Enter your full name",
  "auth_sign_up_email_label": "Email",
  "auth_sign_up_email_hint": "Enter your email",
  "auth_sign_up_password_label": "Password",
  "auth_sign_up_password_hint": "Enter your password",
  "auth_sign_up_confirm_password_label": "Confirm Password",
  "auth_sign_up_confirm_password_hint": "Re-enter your password",
  "auth_sign_up_button": "Sign Up",
  "auth_sign_up_or": "OR",
  "auth_sign_up_google": "Sign up with Google",
  "auth_sign_up_have_account": "Already have an account? ",
  "auth_sign_up_sign_in": "Sign In",
  "auth_sign_up_success": "Account created successfully!",

  "auth_forgot_password_title": "Reset Password",
  "auth_forgot_password_heading": "Forgot Password?",
  "auth_forgot_password_subtitle": "No worries! Enter your email address and we'll send you a link to reset your password.",
  "auth_forgot_password_email_label": "Email Address",
  "auth_forgot_password_email_hint": "Enter your email",
  "auth_forgot_password_button": "Send Reset Link",
  "auth_forgot_password_back": "Back to Sign In",
  "auth_forgot_password_success": "Password reset email sent to {email}",
  "@auth_forgot_password_success": {
    "placeholders": {
      "email": {
        "type": "String"
      }
    }
  },
  "auth_forgot_password_info_title": "What happens next?",
  "auth_forgot_password_step1": "1. Check your email inbox",
  "auth_forgot_password_step2": "2. Click the reset link",
  "auth_forgot_password_step3": "3. Enter your new password",
  "auth_forgot_password_step4": "4. Sign in with new password",
  "auth_forgot_password_help": "Didn't receive the email? Check your spam folder or try again.",

  "auth_email_verification_title": "Verify Your Email",
  "auth_email_verification_heading": "Verify Your Email Address",
  "auth_email_verification_subtitle": "We've sent a verification link to\n{email}",
  "@auth_email_verification_subtitle": {
    "placeholders": {
      "email": {
        "type": "String"
      }
    }
  },
  "auth_email_verification_step1": "1. Check your email inbox",
  "auth_email_verification_step2": "2. Click the verification link",
  "auth_email_verification_step3": "3. Return to this app",
  "auth_email_verification_auto_check": "We're automatically checking your verification status every 3 seconds",
  "auth_email_verification_resend": "Resend Verification Email",
  "auth_email_verification_resend_countdown": "Resend in {seconds}s",
  "@auth_email_verification_resend_countdown": {
    "placeholders": {
      "seconds": {
        "type": "int"
      }
    }
  },
  "auth_email_verification_manual_check": "I've Verified My Email",
  "auth_email_verification_sign_out": "Sign Out",
  "auth_email_verification_help": "Didn't receive the email? Check your spam folder.",
  "auth_email_verification_sent": "Verification email sent! Check your inbox.",
  "auth_email_verification_success": "Email verified successfully!",
  "auth_email_verification_checking": "Checking verification status...",

  "auth_change_password_title": "Change Password",
  "auth_change_password_heading": "Change Your Password",
  "auth_change_password_subtitle": "Enter your current password and choose a new one",
  "auth_change_password_current_label": "Current Password",
  "auth_change_password_current_hint": "Enter your current password",
  "auth_change_password_new_label": "New Password",
  "auth_change_password_new_hint": "Enter your new password",
  "auth_change_password_confirm_label": "Confirm New Password",
  "auth_change_password_confirm_hint": "Re-enter your new password",
  "auth_change_password_button": "Change Password",
  "auth_change_password_success": "Password changed successfully!",
  "auth_change_password_tips_title": "Password Tips",
  "auth_change_password_tip1": "Use at least 8 characters",
  "auth_change_password_tip2": "Mix uppercase and lowercase",
  "auth_change_password_tip3": "Include numbers and symbols",
  "auth_change_password_tip4": "Avoid common words",

  "auth_error_email_required": "Email is required",
  "auth_error_email_invalid": "Enter a valid email",
  "auth_error_password_required": "Password is required",
  "auth_error_password_weak": "Password must be at least 6 characters",
  "auth_error_passwords_not_match": "Passwords do not match",
  "auth_error_full_name_required": "Full name is required",
  "auth_error_current_password_required": "Please enter your current password",
  "auth_error_new_password_required": "Please enter a new password",
  "auth_error_new_password_weak": "Password must be at least 6 characters",
  "auth_error_new_password_same": "New password must be different from current password",
  "auth_error_confirm_password_required": "Please confirm your new password",
  "auth_error_user_not_found": "User not found. Please check your email and try again.",
  "auth_error_wrong_password": "Incorrect password. Please try again.",
  "auth_error_email_in_use": "This email is already registered.",
  "auth_error_weak_password": "Password is too weak. Please use a stronger password.",
  "auth_error_invalid_email": "Invalid email address.",
  "auth_error_network": "Network error. Please check your connection.",
  "auth_error_too_many_requests": "Too many attempts. Please try again later.",
  "auth_error_generic": "An error occurred. Please try again.",
  "auth_error_current_password_wrong": "Current password is incorrect",
  "auth_error_requires_recent_login": "Please sign out and sign in again before changing password"
```

---

## 📝 **Arabic Translations (intl_ar.arb)**

Add these at the end of your `intl_ar.arb` file (before the closing `}`):

```json
  "auth_sign_in_title": "تسجيل الدخول",
  "auth_sign_in_welcome": "مرحباً بعودتك!",
  "auth_sign_in_subtitle": "سجل دخولك للمتابعة",
  "auth_sign_in_email_label": "البريد الإلكتروني",
  "auth_sign_in_email_hint": "أدخل بريدك الإلكتروني",
  "auth_sign_in_password_label": "كلمة المرور",
  "auth_sign_in_password_hint": "أدخل كلمة المرور",
  "auth_sign_in_forgot_password": "نسيت كلمة المرور؟",
  "auth_sign_in_button": "تسجيل الدخول",
  "auth_sign_in_or": "أو",
  "auth_sign_in_google": "تسجيل الدخول بواسطة جوجل",
  "auth_sign_in_no_account": "ليس لديك حساب؟ ",
  "auth_sign_in_sign_up": "إنشاء حساب",
  "auth_sign_in_success": "تم تسجيل الدخول بنجاح!",

  "auth_sign_up_title": "إنشاء حساب",
  "auth_sign_up_welcome": "إنشاء حساب جديد",
  "auth_sign_up_subtitle": "أنشئ حساباً للبدء",
  "auth_sign_up_full_name_label": "الاسم الكامل",
  "auth_sign_up_full_name_hint": "أدخل اسمك الكامل",
  "auth_sign_up_email_label": "البريد الإلكتروني",
  "auth_sign_up_email_hint": "أدخل بريدك الإلكتروني",
  "auth_sign_up_password_label": "كلمة المرور",
  "auth_sign_up_password_hint": "أدخل كلمة المرور",
  "auth_sign_up_confirm_password_label": "تأكيد كلمة المرور",
  "auth_sign_up_confirm_password_hint": "أعد إدخال كلمة المرور",
  "auth_sign_up_button": "إنشاء حساب",
  "auth_sign_up_or": "أو",
  "auth_sign_up_google": "التسجيل بواسطة جوجل",
  "auth_sign_up_have_account": "لديك حساب بالفعل؟ ",
  "auth_sign_up_sign_in": "تسجيل الدخول",
  "auth_sign_up_success": "تم إنشاء الحساب بنجاح!",

  "auth_forgot_password_title": "إعادة تعيين كلمة المرور",
  "auth_forgot_password_heading": "نسيت كلمة المرور؟",
  "auth_forgot_password_subtitle": "لا تقلق! أدخل بريدك الإلكتروني وسنرسل لك رابط لإعادة تعيين كلمة المرور.",
  "auth_forgot_password_email_label": "البريد الإلكتروني",
  "auth_forgot_password_email_hint": "أدخل بريدك الإلكتروني",
  "auth_forgot_password_button": "إرسال رابط إعادة التعيين",
  "auth_forgot_password_back": "العودة لتسجيل الدخول",
  "auth_forgot_password_success": "تم إرسال بريد إعادة تعيين كلمة المرور إلى {email}",
  "@auth_forgot_password_success": {
    "placeholders": {
      "email": {
        "type": "String"
      }
    }
  },
  "auth_forgot_password_info_title": "ماذا سيحدث بعد ذلك؟",
  "auth_forgot_password_step1": "1. تحقق من بريدك الإلكتروني",
  "auth_forgot_password_step2": "2. اضغط على رابط إعادة التعيين",
  "auth_forgot_password_step3": "3. أدخل كلمة المرور الجديدة",
  "auth_forgot_password_step4": "4. سجل الدخول بكلمة المرور الجديدة",
  "auth_forgot_password_help": "لم تستلم البريد؟ تحقق من مجلد الرسائل غير المرغوب فيها أو حاول مرة أخرى.",

  "auth_email_verification_title": "تأكيد البريد الإلكتروني",
  "auth_email_verification_heading": "تأكيد عنوان بريدك الإلكتروني",
  "auth_email_verification_subtitle": "لقد أرسلنا رابط التأكيد إلى\n{email}",
  "@auth_email_verification_subtitle": {
    "placeholders": {
      "email": {
        "type": "String"
      }
    }
  },
  "auth_email_verification_step1": "1. تحقق من بريدك الإلكتروني",
  "auth_email_verification_step2": "2. اضغط على رابط التأكيد",
  "auth_email_verification_step3": "3. ارجع إلى التطبيق",
  "auth_email_verification_auto_check": "نحن نتحقق تلقائياً من حالة التأكيد كل 3 ثوانٍ",
  "auth_email_verification_resend": "إعادة إرسال بريد التأكيد",
  "auth_email_verification_resend_countdown": "إعادة الإرسال خلال {seconds} ث",
  "@auth_email_verification_resend_countdown": {
    "placeholders": {
      "seconds": {
        "type": "int"
      }
    }
  },
  "auth_email_verification_manual_check": "لقد أكدت بريدي الإلكتروني",
  "auth_email_verification_sign_out": "تسجيل الخروج",
  "auth_email_verification_help": "لم تستلم البريد؟ تحقق من مجلد الرسائل غير المرغوب فيها.",
  "auth_email_verification_sent": "تم إرسال بريد التأكيد! تحقق من بريدك.",
  "auth_email_verification_success": "تم تأكيد البريد الإلكتروني بنجاح!",
  "auth_email_verification_checking": "جارٍ التحقق من حالة التأكيد...",

  "auth_change_password_title": "تغيير كلمة المرور",
  "auth_change_password_heading": "تغيير كلمة المرور",
  "auth_change_password_subtitle": "أدخل كلمة المرور الحالية واختر واحدة جديدة",
  "auth_change_password_current_label": "كلمة المرور الحالية",
  "auth_change_password_current_hint": "أدخل كلمة المرور الحالية",
  "auth_change_password_new_label": "كلمة المرور الجديدة",
  "auth_change_password_new_hint": "أدخل كلمة المرور الجديدة",
  "auth_change_password_confirm_label": "تأكيد كلمة المرور الجديدة",
  "auth_change_password_confirm_hint": "أعد إدخال كلمة المرور الجديدة",
  "auth_change_password_button": "تغيير كلمة المرور",
  "auth_change_password_success": "تم تغيير كلمة المرور بنجاح!",
  "auth_change_password_tips_title": "نصائح لكلمة المرور",
  "auth_change_password_tip1": "استخدم 8 أحرف على الأقل",
  "auth_change_password_tip2": "اخلط بين الأحرف الكبيرة والصغيرة",
  "auth_change_password_tip3": "أضف أرقاماً ورموزاً",
  "auth_change_password_tip4": "تجنب الكلمات الشائعة",

  "auth_error_email_required": "البريد الإلكتروني مطلوب",
  "auth_error_email_invalid": "أدخل بريداً إلكترونياً صحيحاً",
  "auth_error_password_required": "كلمة المرور مطلوبة",
  "auth_error_password_weak": "يجب أن تكون كلمة المرور 6 أحرف على الأقل",
  "auth_error_passwords_not_match": "كلمات المرور غير متطابقة",
  "auth_error_full_name_required": "الاسم الكامل مطلوب",
  "auth_error_current_password_required": "الرجاء إدخال كلمة المرور الحالية",
  "auth_error_new_password_required": "الرجاء إدخال كلمة مرور جديدة",
  "auth_error_new_password_weak": "يجب أن تكون كلمة المرور 6 أحرف على الأقل",
  "auth_error_new_password_same": "يجب أن تكون كلمة المرور الجديدة مختلفة عن الحالية",
  "auth_error_confirm_password_required": "الرجاء تأكيد كلمة المرور الجديدة",
  "auth_error_user_not_found": "المستخدم غير موجود. تحقق من بريدك الإلكتروني وحاول مرة أخرى.",
  "auth_error_wrong_password": "كلمة مرور غير صحيحة. حاول مرة أخرى.",
  "auth_error_email_in_use": "هذا البريد الإلكتروني مسجل بالفعل.",
  "auth_error_weak_password": "كلمة المرور ضعيفة جداً. استخدم كلمة مرور أقوى.",
  "auth_error_invalid_email": "عنوان بريد إلكتروني غير صحيح.",
  "auth_error_network": "خطأ في الشبكة. تحقق من اتصالك.",
  "auth_error_too_many_requests": "محاولات كثيرة جداً. حاول مرة أخرى لاحقاً.",
  "auth_error_generic": "حدث خطأ. حاول مرة أخرى.",
  "auth_error_current_password_wrong": "كلمة المرور الحالية غير صحيحة",
  "auth_error_requires_recent_login": "الرجاء تسجيل الخروج ثم الدخول مرة أخرى قبل تغيير كلمة المرور"
```

---

## 🎯 **How to Use**

### **Step 1: Add to intl_en.arb**
1. Open `lib/l10n/intl_en.arb`
2. Add the English translations above (before the closing `}`)
3. Save the file

### **Step 2: Add to intl_ar.arb**
1. Open `lib/l10n/intl_ar.arb`
2. Add the Arabic translations above (before the closing `}`)
3. Save the file

### **Step 3: Generate Translations**
Run this command:
```bash
flutter pub run intl_utils:generate
```

Or:
```bash
dart run intl_utils:generate
```

### **Step 4: Use in Code**
```dart
import 'package:chronova/generated/l10n.dart';

// In your widget
Text(S.of(context).auth_sign_in_title)
Text(S.of(context).auth_sign_in_welcome)
Text(S.of(context).auth_sign_in_subtitle)
```

---

## ✅ **Translation Keys Summary**

**Total Keys:** 100+

**Categories:**
- Sign In (14 keys)
- Sign Up (14 keys)
- Forgot Password (11 keys)
- Email Verification (13 keys)
- Change Password (13 keys)
- Error Messages (20 keys)

---

## 📝 **Example Usage in Forgot Password Screen**

```dart
Text(
  S.of(context).auth_forgot_password_heading,
  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
)

Text(
  S.of(context).auth_forgot_password_subtitle,
  style: TextStyle(fontSize: 16),
)

TextFormField(
  decoration: InputDecoration(
    labelText: S.of(context).auth_forgot_password_email_label,
    hintText: S.of(context).auth_forgot_password_email_hint,
  ),
)

ElevatedButton(
  onPressed: () {},
  child: Text(S.of(context).auth_forgot_password_button),
)
```

---

**All translations are ready to use!** 🎉

Just add them to your `.arb` files and run the generate command!
