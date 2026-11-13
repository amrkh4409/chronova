# 🎨 Custom Auth Snackbar - Usage Guide

## ✅ **Component Created**

**File:** `lib/features/authentication/presentation/components/custom_auth_snackbar.dart`

---

## 🎯 **Three Variants**

### **1. Info (Default)**
- **Background:** `onPrimary` color
- **Text:** `primary` color
- **Icon:** Info icon
- **Use:** General information messages

### **2. Success**
- **Background:** Green
- **Text:** White
- **Icon:** Check circle
- **Use:** Success messages

### **3. Error**
- **Background:** `error` color
- **Text:** White
- **Icon:** Error icon
- **Use:** Error messages

---

## 📝 **How to Use**

### **Method 1: Using Convenience Methods (Recommended)**

```dart
import 'package:chronova/features/authentication/presentation/components/custom_auth_snackbar.dart';

// Success message
CustomAuthSnackbar.showSuccess(
  context,
  S.of(context).auth_email_verification_success,
);

// Error message
CustomAuthSnackbar.showError(
  context,
  state.message,
);

// Info message
CustomAuthSnackbar.showInfo(
  context,
  S.of(context).auth_email_verification_sent,
);
```

### **Method 2: Using Main Method**

```dart
CustomAuthSnackbar.show(
  context,
  message: 'Your message here',
  type: AuthSnackbarType.success, // or .error or .info
  duration: const Duration(seconds: 3), // Optional
);
```

---

## 🎨 **Features**

- ✅ **Floating behavior** - Appears above content
- ✅ **Rounded corners** - 10px border radius
- ✅ **Icon + Text** - Clear visual feedback
- ✅ **Theme-aware** - Uses theme colors
- ✅ **Responsive** - Adapts to content
- ✅ **Auto-dismiss** - 3 seconds default

---

## 📱 **Example: Email Verification Screen**

### **Before:**
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(S.of(context).auth_email_verification_sent),
    backgroundColor: Colors.green,
  ),
);
```

### **After:**
```dart
CustomAuthSnackbar.showSuccess(
  context,
  S.of(context).auth_email_verification_sent,
);
```

---

## 🔄 **Replace in All Auth Screens**

### **Sign In Screen:**
```dart
// Error
CustomAuthSnackbar.showError(context, state.message);
```

### **Sign Up Screen:**
```dart
// Success
CustomAuthSnackbar.showSuccess(context, S.of(context).auth_sign_up_success);
```

### **Forgot Password Screen:**
```dart
// Success
CustomAuthSnackbar.showSuccess(
  context,
  S.of(context).auth_forgot_password_success.replaceAll('{email}', _emailController.text),
);

// Error
CustomAuthSnackbar.showError(context, state.message);
```

### **Email Verification Screen:**
```dart
// Success - Email sent
CustomAuthSnackbar.showSuccess(
  context,
  S.of(context).auth_email_verification_sent,
);

// Success - Verified
CustomAuthSnackbar.showSuccess(
  context,
  S.of(context).auth_email_verification_success,
);

// Error
CustomAuthSnackbar.showError(context, state.message);
```

### **Change Password Screen:**
```dart
// Success
CustomAuthSnackbar.showSuccess(
  context,
  S.of(context).auth_change_password_success,
);

// Error
CustomAuthSnackbar.showError(context, state.message);
```

---

## ✅ **Summary**

**Status:** ✅ **READY TO USE**

**Component:** `custom_auth_snackbar.dart`

**Methods:**
- `CustomAuthSnackbar.showSuccess(context, message)`
- `CustomAuthSnackbar.showError(context, message)`
- `CustomAuthSnackbar.showInfo(context, message)`

**Next Steps:**
1. Import in auth screens
2. Replace old SnackBar calls
3. Test all variants

---

**Consistent, beautiful snackbars across all authentication screens!** 🎉
