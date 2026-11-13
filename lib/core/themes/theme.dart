import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        brightness: Brightness.light,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        onSecondary: AppColors.subSecondary,

        onPrimary: AppColors.subPrimary,
        surface: AppColors.componentsBackground,
        error: AppColors.red,
        onError: AppColors.subRed,
      ),
      scaffoldBackgroundColor: Colors.white,
      fontFamily: "Cairo",

      textTheme: TextTheme(
        // For main titles and headings
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.title,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.title,
        ),
        headlineSmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.title,
        ),
        // For card titles and important texts
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.title,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.title,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.title,
        ),
        // For regular body text
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: AppColors.title.withValues(alpha: 0.6),
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.title.withValues(alpha: 0.6),
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: AppColors.title.withValues(alpha: 0.6),
        ),
        // For captions and less important text
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.title.withValues(alpha: 0.8),
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.title.withValues(alpha: 0.8),
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: AppColors.title.withValues(alpha: 0.8),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: Colors.blue, // لون النص لما يكون محدد
              fontWeight: FontWeight.w700, // زيادة السمك
              // زيادة السمك
              fontSize: 12,
            );
          }
          return TextStyle(
            color: AppColors.title.withValues(
              alpha: 0.4,
            ), // لون النص لما يكون غير محدد
            fontWeight: FontWeight.w400,
            fontSize: 12,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: AppColors.primary);
          } else {
            return IconThemeData(
              color: AppColors.title.withValues(alpha: 0.4),
            );
          }
        }),
      ),

      checkboxTheme: CheckboxThemeData(
        // shape: RoundedRectangleBorder(
        //   // شكل الـ box
        //   borderRadius: BorderRadius.circular(6),
        // ),
        side: BorderSide.none,

        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary; // اللون لما يكون متعلم
          }
          return Colors.transparent; // اللون العادي
        }),
        checkColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary; // اللون لما يكون متعلم
          }
          return Colors.transparent; // اللون العادي
        }),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: const TextStyle(fontFamily: "Cairo"),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          overlayColor: Color(0xFFC2C2C2),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          shadowColor: Colors.transparent,
          textStyle: const TextStyle(
            fontFamily: "Cairo",
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),

      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: TextStyle(
          color: AppColors.title.withValues(alpha: 0.8),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        disabledColor: AppColors.title.withValues(alpha: 0.3),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.componentsBackground,
          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusColor: AppColors.primary,

          hintStyle: TextStyle(
            color: AppColors.title.withValues(alpha: 0.5),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          labelStyle: TextStyle(
            color: AppColors.title.withValues(alpha: 0.8),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        menuStyle: MenuStyle(
          backgroundColor: WidgetStateProperty.all(
            AppColors.componentsBackground,
          ),
          elevation: WidgetStateProperty.all(1),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          padding: WidgetStateProperty.all(EdgeInsets.symmetric(vertical: 8)),
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
      ),



    );
    
  }

  ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        brightness: Brightness.dark,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        onSecondary: AppColors.darkSubSecondary,
        onPrimary: AppColors.darkSubPrimary,
        surface: AppColors.darkComponentsBackground,
        error: AppColors.red,
        onError: AppColors.darkSubRed,
      ),

      scaffoldBackgroundColor: Color(0xff121113),
      fontFamily: "Cairo",

      textTheme: TextTheme(
        // For main titles and headings
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.darkTitle,
        ),
        headlineSmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle,
        ),
        // For card titles and important texts
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle,
        ),
        // For regular body text
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: AppColors.darkTitle.withValues(alpha: 0.4),
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.darkTitle.withValues(alpha: 0.4),
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: AppColors.darkTitle.withValues(alpha: 0.4),
        ),
        // For captions and less important text
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle.withValues(alpha: 0.4),
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle.withValues(alpha: 0.4),
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: AppColors.darkTitle.withValues(alpha: 0.4),
        ),
      ),



      navigationBarTheme: NavigationBarThemeData(
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: AppColors.primary);
          } else {
            return IconThemeData(
              color: AppColors.darkTitle.withValues(alpha: 0.4),
            );
          }
        }),

        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: Colors.blue, // لون النص لما يكون محدد
              fontWeight: FontWeight.w700, // زيادة السمك
              fontSize: 12,
            );
          }
          return TextStyle(
            color: AppColors.darkTitle.withValues(
              alpha: 0.4,
            ), // لون النص لما يكون غير محدد
            fontWeight: FontWeight.w400,
            fontSize: 12,
          );
        }),
      ),

      checkboxTheme: CheckboxThemeData(
        // shape: RoundedRectangleBorder(
        //   // شكل الـ box
        //   borderRadius: BorderRadius.circular(6),
        // ),
        side: BorderSide.none,

        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary; // اللون لما يكون متعلم
          }
          return Colors.transparent; // اللون العادي
        }),
        checkColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary; // اللون لما يكون متعلم
          }
          return Colors.transparent; // اللون العادي
        }),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: const TextStyle(fontFamily: "Cairo"),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          overlayColor: Color(0xFFC2C2C2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontFamily: "Cairo",
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),

      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: TextStyle(
          color: AppColors.darkTitle.withValues(alpha: 0.8),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        disabledColor: AppColors.darkTitle.withValues(alpha: 0.3),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.darkComponentsBackground,
          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusColor: AppColors.primary,

          hintStyle: TextStyle(
            color: AppColors.darkTitle.withValues(alpha: 0.5),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          labelStyle: TextStyle(
            color: AppColors.darkTitle.withValues(alpha: 0.8),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        menuStyle: MenuStyle(
          backgroundColor: WidgetStateProperty.all(
            AppColors.darkComponentsBackground,
          ),
          elevation: WidgetStateProperty.all(1),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          padding: WidgetStateProperty.all(EdgeInsets.symmetric(vertical: 8)),
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
      ),
    );
  }
}
