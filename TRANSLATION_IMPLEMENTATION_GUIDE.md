# 🌍 Complete Translation Implementation Guide

## ✅ **Step-by-Step: Add Translations & Use Them**

---

## 📝 **Step 1: Add Minimal Auth Translations**

### **File: `lib/l10n/intl_en.arb`**

Find the **last line** before the closing `}` (should be around line 233) and add a comma, then add:

```json
,
"forgot_password": "Forgot Password?",
"reset_password": "Reset Password",
"send_reset_link": "Send Reset Link",
"back_to_sign_in": "Back to Sign In",
"enter_email": "Enter your email",
"email_address": "Email Address"
```

### **File: `lib/l10n/intl_ar.arb`**

Do the same - find the last line before `}` and add:

```json
,
"forgot_password": "نسيت كلمة المرور؟",
"reset_password": "إعادة تعيين كلمة المرور",
"send_reset_link": "إرسال رابط إعادة التعيين",
"back_to_sign_in": "العودة لتسجيل الدخول",
"enter_email": "أدخل بريدك الإلكتروني",
"email_address": "البريد الإلكتروني"
```

---

## 📝 **Step 2: Generate Translations**

Run this command:

```bash
flutter pub run intl_utils:generate
```

Or:

```bash
dart run intl_utils:generate
```

This will update `lib/generated/l10n.dart` with your new translations.

---

## 📝 **Step 3: Use in Forgot Password Screen**

Here's how to update the screen (I'll show the key changes):

### **Before (Hardcoded):**

```dart
Text(
  'Reset Password',
  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
)
```

### **After (Translated):**

```dart
import 'package:chronova/generated/l10n.dart';

Text(
  S.of(context).reset_password,
  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
)
```

---

## 🎯 **Complete Example: Forgot Password Screen with Translations**

Here are the key sections to update:

### **1. Import**

Add at the top:

```dart
import 'package:chronova/generated/l10n.dart';
```

### **2. Title**

```dart
// Old:
Text('Reset Password', ...)

// New:
Text(S.of(context).reset_password, ...)
```

### **3. Heading**

```dart
// Old:
Text('Forgot Password?', ...)

// New:
Text(S.of(context).forgot_password, ...)
```

### **4. Email Field**

```dart
// Old:
TextFormField(
  decoration: InputDecoration(
    labelText: 'Email Address',
    hintText: 'Enter your email',
  ),
)

// New:
TextFormField(
  decoration: InputDecoration(
    labelText: S.of(context).email_address,
    hintText: S.of(context).enter_email,
  ),
)
```

### **5. Button**

```dart
// Old:
ElevatedButton(
  child: Text('Send Reset Link'),
)

// New:
ElevatedButton(
  child: Text(S.of(context).send_reset_link),
)
```

### **6. Back Button**

```dart
// Old:
TextButton(
  child: Text('Back to Sign In'),
)

// New:
TextButton(
  child: Text(S.of(context).back_to_sign_in),
)
```

---

## ✅ **Testing**

### **Test English:**
1. Open app
2. Change language to English (if not already)
3. Go to Forgot Password screen
4. Should see: "Reset Password", "Forgot Password?", etc.

### **Test Arabic:**
1. Open app
2. Change language to Arabic
3. Go to Forgot Password screen
4. Should see: "إعادة تعيين كلمة المرور", "نسيت كلمة المرور؟", etc.

---

## 📋 **Quick Reference: All Translation Keys**

Use these in your code with `S.of(context).key_name`:

| Key | English | Arabic |
|-----|---------|--------|
| `forgot_password` | Forgot Password? | نسيت كلمة المرور؟ |
| `reset_password` | Reset Password | إعادة تعيين كلمة المرور |
| `send_reset_link` | Send Reset Link | إرسال رابط إعادة التعيين |
| `back_to_sign_in` | Back to Sign In | العودة لتسجيل الدخول |
| `enter_email` | Enter your email | أدخل بريدك الإلكتروني |
| `email_address` | Email Address | البريد الإلكتروني |

---

## 🎯 **Pattern to Follow**

For ANY text in your app:

1. **Add to `.arb` files:**
   ```json
   "my_key": "My Text"
   ```

2. **Generate:**
   ```bash
   flutter pub run intl_utils:generate
   ```

3. **Use in code:**
   ```dart
   Text(S.of(context).my_key)
   ```

---

## ✅ **Summary**

1. ✅ Add translations to `intl_en.arb` and `intl_ar.arb`
2. ✅ Run `flutter pub run intl_utils:generate`
3. ✅ Import `package:chronova/generated/l10n.dart`
4. ✅ Use `S.of(context).key_name` instead of hardcoded strings

---

**That's it! Your app is now multilingual!** 🎉

**Want me to update the actual Forgot Password screen file with these translations?**
