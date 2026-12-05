import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class AppSearchTextField extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: AppColor.blackColor.withValues(alpha: 0.04),
            offset: const Offset(0, 2),
            blurRadius: 9,
            spreadRadius: 0,
          ),
        ],
      ),
      child: TextFormField(
        cursorColor: AppColor.blackFont,
        style: TextStyle(
          fontSize: 13,
          color: AppColor.blackFont,
          fontWeight: FontWeight.w400,
        ),
        decoration: InputDecoration(
          hintText: "ابحث عن",
          hintStyle: TextStyle(
            fontSize: 13,
            color: AppColor.hintText,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.w,
              vertical: 8.h,
            ),
            child: SvgPicture.asset(AppAssets.searchIcon),
          ),
          suffixIcon: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.w,
              vertical: 8.h,
            ),
            child: SvgPicture.asset(AppAssets.filterIcon),
          ),
          filled: true,
          fillColor: AppColor.whiteColor,
          contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          border: _outLineInputBorder(),
          enabledBorder: _outLineInputBorder(),
          focusedBorder: _outLineInputBorder(),
        ),
      ),
    );
  }

  OutlineInputBorder _outLineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(color: AppColor.whiteColor, width: 1),
    );
  }
}
