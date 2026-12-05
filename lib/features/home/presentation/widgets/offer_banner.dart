import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class OffersBanner extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 324 / 158,
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColor.activeDotsIndecatorOnBording,
          borderRadius: BorderRadius.circular(16.r),
          image: DecorationImage(
            image: AssetImage(AppAssets.offersBannerBg),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              bottom: 0,
              child: SvgPicture.asset(AppAssets.offersGreenShape),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(start: 24.w, end: 16.w),
              child: _textBody(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            "عروض العيد",
            style: TextStyle(
              color: AppColor.whiteColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "خصم 25%",
              style: TextStyle(
                color: AppColor.whiteColor,
                fontSize: 19.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColor.whiteColor,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 28.w),
            child: Text(
              "تسوق الان",
              style: TextStyle(
                color: AppColor.primaryColor,
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
