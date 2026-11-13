# Custom Components Usage Guide

## CustomTextField

The `CustomTextField` is a reusable text field component with consistent styling across the app.

### Basic Usage

```dart
import 'package:chronova/core/components/custom_text_field.dart';
import 'package:solar_icons/solar_icons.dart';

CustomTextField(
  controller: _nameController,
  label: 'Full Name',
  hint: 'Enter your full name',
  prefixIcon: SolarIconsOutline.user,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    return null;
  },
)
```

### Password Field

```dart
CustomTextField(
  controller: _passwordController,
  label: 'Password',
  hint: 'Enter your password',
  prefixIcon: SolarIconsOutline.lockPassword,
  isPassword: true,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  },
)
```

### Read-Only Field

```dart
CustomTextField(
  initialValue: user.email,
  label: 'Email',
  hint: user.email,
  prefixIcon: SolarIconsOutline.letter,
  enabled: false,
  readOnly: true,
)
```

### With onChange Callback

```dart
CustomTextField(
  controller: _searchController,
  label: 'Search',
  hint: 'Search items...',
  prefixIcon: SolarIconsOutline.magnifier,
  onChanged: (value) {
    // Handle search
    print('Searching for: $value');
  },
)
```

### Multi-line Text Field

```dart
CustomTextField(
  controller: _descriptionController,
  label: 'Description',
  hint: 'Enter description',
  maxLines: 5,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter description';
    }
    return null;
  },
)
```

## CustomSnackBar

The `CustomSnackBar` utility provides consistent feedback messages.

### Success Message

```dart
import 'package:chronova/core/utils/custom_snackbar.dart';

CustomSnackBar.showSuccess(
  context,
  'Profile updated successfully!',
);
```

### Error Message

```dart
CustomSnackBar.showError(
  context,
  'Failed to save changes. Please try again.',
);
```

### Warning Message

```dart
CustomSnackBar.showWarning(
  context,
  'Your session is about to expire.',
);
```

### Info Message

```dart
CustomSnackBar.showInfo(
  context,
  'New features are available!',
);
```

### Custom Duration

```dart
CustomSnackBar.show(
  context,
  message: 'This message will stay longer',
  type: SnackBarType.info,
  duration: Duration(seconds: 5),
);
```

## ProfilePictureHelper

Helper class for generating profile pictures from initials.

### Get Initials

```dart
import 'package:chronova/core/utils/profile_picture_helper.dart';

String initials = ProfilePictureHelper.getInitials('John Doe');
// Returns: 'JD'
```

### Get Color from Name

```dart
Color color = ProfilePictureHelper.getColorFromName('John Doe');
// Returns consistent color based on name
```

### Build Initials Avatar

```dart
Widget avatar = ProfilePictureHelper.buildInitialsAvatar(
  fullName: 'John Doe',
  size: 100,
  fontSize: 40,
);
```

### Usage in Profile Picture

```dart
Container(
  width: 100,
  height: 100,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(
      color: Theme.of(context).colorScheme.primary,
      width: 3,
    ),
  ),
  child: ClipOval(
    child: user.photoUrl != null && user.photoUrl!.isNotEmpty
        ? Image.network(
            user.photoUrl!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              // Fallback to initials
              return ProfilePictureHelper.buildInitialsAvatar(
                fullName: user.fullName,
                size: 100,
                fontSize: 40,
              );
            },
          )
        : ProfilePictureHelper.buildInitialsAvatar(
            fullName: user.fullName,
            size: 100,
            fontSize: 40,
          ),
  ),
)
```

## Complete Form Example

Here's a complete example using all components together:

```dart
import 'package:chronova/core/components/custom_text_field.dart';
import 'package:chronova/core/utils/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

class MyFormScreen extends StatefulWidget {
  const MyFormScreen({super.key});

  @override
  State<MyFormScreen> createState() => _MyFormScreenState();
}

class _MyFormScreenState extends State<MyFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Your submission logic here
      await Future.delayed(Duration(seconds: 2)); // Simulate API call
      
      if (mounted) {
        CustomSnackBar.showSuccess(
          context,
          'Form submitted successfully!',
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(
          context,
          'Failed to submit: $e',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Form'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField(
                controller: _nameController,
                label: 'Full Name',
                hint: 'Enter your full name',
                prefixIcon: SolarIconsOutline.user,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              
              CustomTextField(
                controller: _emailController,
                label: 'Email',
                hint: 'Enter your email',
                prefixIcon: SolarIconsOutline.letter,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter valid email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              
              CustomTextField(
                controller: _passwordController,
                label: 'Password',
                hint: 'Enter your password',
                prefixIcon: SolarIconsOutline.lockPassword,
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 40),
              
              ElevatedButton(
                onPressed: _isLoading ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Submit',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

## Best Practices

1. **Always use Form widget** with CustomTextField for validation
2. **Dispose controllers** in the dispose method
3. **Check mounted** before showing snackbars after async operations
4. **Use consistent icons** from solar_icons package
5. **Provide meaningful error messages** in validators
6. **Show loading states** during async operations
7. **Use appropriate keyboard types** (email, number, etc.)
8. **Implement proper error handling** with try-catch blocks
