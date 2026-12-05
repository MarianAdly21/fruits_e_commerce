import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class NotifiIconCustomWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34.h,
      width: 34.h,
      decoration: BoxDecoration(
        color: AppColor.notifIconBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 7.w),
        child: SvgPicture.asset(AppAssets.notifIcon),
      ),
    );
  }
}
