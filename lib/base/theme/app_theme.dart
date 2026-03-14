import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qsystems/base/theme/s_text_theme.dart';

import '../utils/app_color.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColor.black700,
      textTheme: STextTheme.textTheme,
      scaffoldBackgroundColor: AppColor.bgColor,

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size(double.infinity, 48.h)),
          backgroundColor: WidgetStateProperty.all(AppColor.black700),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size(double.infinity, 48.h)),
          side: WidgetStateProperty.all(BorderSide(color: AppColor.black700)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
          ),
          backgroundColor: WidgetStateProperty.all(Colors.white),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColor.black100,
        contentPadding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 10.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.black100, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4.r),
          borderSide: BorderSide(color: AppColor.black100, width: 1.w),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.black100, width: 1.w),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.red, width: 1.w),
        ),
        labelStyle: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(color: AppColor.black350),
        hintStyle: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(color: AppColor.black350),
        iconColor: AppColor.gray800,
      ),
    );
  }
}
