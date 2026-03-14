import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../base/utils/app_color.dart';

class AppButton {
  static Widget button({
    required String title,
    required VoidCallback onPressed,
    Color color = AppColor.primaryOrange,
    Color txtColor = Colors.white,

    // 👇 optional border
    bool hasBorder = false,
    Color borderColor = Colors.white,
    double borderWidth = 1.5,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: hasBorder
              ? BorderSide(color: borderColor, width: borderWidth)
              : BorderSide.none,
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          color: txtColor,
        ),
      ),
    );
  }
}
