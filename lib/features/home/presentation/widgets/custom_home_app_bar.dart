import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class CustomHomeAppBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text("صباح الخير !.."),
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColor.smallTextColor,
      ),
      subtitle: Text("أحمد مصطفي"),
      subtitleTextStyle: TextStyle(
        color: AppColor.blackFont,
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),
      trailing: Container(
        height: 34.h,
        width: 34.h,
        decoration: BoxDecoration(
          color: AppColor.notifIconBg,
           borderRadius: BorderRadius.circular(20)
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 7.w),
          child: SvgPicture.asset(AppAssets.notifIcon),
        ),
      ),
      leading: Image.asset(AppAssets.profile, width: 44.w, height: 44.h),
    );
  }
}
