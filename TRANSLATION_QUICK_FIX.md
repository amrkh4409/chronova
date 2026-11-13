# 🌍 Quick Translation Setup Guide

## Problem
The `.arb` files got corrupted during editing. Here's the simple solution:

---

## ✅ **Solution: Manual Copy-Paste**

### **Step 1: Add to `intl_en.arb`**

Open `lib/l10n/intl_en.arb` and add these lines **before the last `}`**:

```json
,
"auth_forgot_password_title": "Reset Password",
"auth_forgot_password_heading": "Forgot Password?",
"auth_forgot_password_subtitle": "No worries! Enter your email address and we'll send you a link to reset your password.",
"auth_forgot_password_button": "Send Reset Link",
"auth_forgot_password_back": "Back to Sign In"
```

### **Step 2: Add to `intl_ar.arb`**

Open `lib/l10n/intl_ar.arb` and add these lines **before the last `}`**:

```json
,
"auth_forgot_password_title": "إعادة تعيين كلمة المرور",
"auth_forgot_password_heading": "نسيت كلمة المرور؟",
"auth_forgot_password_subtitle": "لا تقلق! أدخل بريدك الإلكتروني وسنرسل لك رابط لإعادة تعيين كلمة المرور.",
"auth_forgot_password_button": "إرسال رابط إعادة التعيين",
"auth_forgot_password_back": "العودة لتسجيل الدخول"
```

### **Step 3: Generate**

```bash
flutter pub run intl_utils:generate
```

### **Step 4: Use in Code**

See the updated `forgot_password_screen.dart` file I'm creating below!

---

## 📝 **I'll update the Forgot Password screen as an example**

Check the file after I create it!
