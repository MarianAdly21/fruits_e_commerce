import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:fruits_e_commerce/core/widgets/nav_bar_item.dart';
import 'package:fruits_e_commerce/features/home/domian/entites/bottom_nav_bar_entity.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const new({super.key, required this.currentIndex, required this.onTap});

  static List<BottomNavBarEntity> items = [
    BottomNavBarEntity(
      inActiveIcon: AppAssets.homeIcon,
      activeIcon: AppAssets.homeBoldIcon,
      label: "الرئيسية",
    ),
    BottomNavBarEntity(
      inActiveIcon: AppAssets.productsIcon,
      activeIcon: AppAssets.productsBoldIcon,
      label: "المنتجات",
    ),
    BottomNavBarEntity(
      inActiveIcon: AppAssets.shoppingCartIcon,
      activeIcon: AppAssets.shoppingCartBoldIcon,
      label: "السلة",
    ),
    BottomNavBarEntity(
      inActiveIcon: AppAssets.userIcon,
      activeIcon: AppAssets.userBoldIcon,
      label: "حسابي",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadiusDirectional.only(
          topEnd: Radius.circular(30.r),
          topStart: Radius.circular(30.r),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.blackColor.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 27.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (i) {
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(i),
              child: NavBarItem(item: items[i], isSelected: i == currentIndex),
            );
          }),
        ),
      ),
    );
  }
}

