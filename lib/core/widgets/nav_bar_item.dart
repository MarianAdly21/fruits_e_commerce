import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruits_e_commerce/features/home/domian/entites/bottom_nav_bar_entity.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class NavBarItem extends StatelessWidget {
  final BottomNavBarEntity item;
  final bool isSelected;

  const new({super.key, required this.item, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      decoration: ShapeDecoration(
        color: isSelected ? AppColor.selectedContianerBg : AppColor.transparent,
        shape: const StadiumBorder(),
      ),
      child: Row(
        children: [
          Container(
            width: 30.w,
            height: 30.h,
            decoration: BoxDecoration(
              color: isSelected ? AppColor.primaryColor : AppColor.transparent,
              //  shape: BoxShape.circle,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 8.h),
              child: isSelected
                  ? SvgPicture.asset(item.activeIcon)
                  : SvgPicture.asset(item.inActiveIcon),
            ),
          ),
          if (isSelected) ...[
            SizedBox(width: 4.w),
            Text(
              item.label,
              style: const TextStyle(
                color: AppColor.primaryColor,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4.w),
          ],
        ],
      ),
    );
  }
}
