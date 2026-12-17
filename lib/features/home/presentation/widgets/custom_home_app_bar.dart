import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:fruits_e_commerce/core/widgets/notifi_icon_custom_widget.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class CustomHomeAppBar extends StatelessWidget {
  const new({super.key,required this.name});
final String name;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text("صباح الخير !.."),
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColor.smallTextColor,
      ),
      subtitle: Text(name),
      subtitleTextStyle: TextStyle(
        color: AppColor.blackFont,
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),
      trailing: NotifiIconCustomWidget(),
      leading: Image.asset(AppAssets.profile, width: 44.w, height: 44.h),
    );
  }
}
