import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.imagePath,
    required this.name,
    required this.price,
    this.unit = "الكيلو",
    this.isFavorite = false,
    this.onFavoriteTap,
    this.onAddTap,
    this.onTap,
  });

  final String imagePath;
  final String name;
  final num price;
  final String unit;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onAddTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.gridViewBg,
      borderRadius: BorderRadius.circular(4.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                vertical: 16.h,
                horizontal: 8.w,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: Image.asset(imagePath, fit: BoxFit.fill),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.blackFont,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "$priceجنية",
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.pricTextColor, // orange
                                      ),
                                    ),
                                    TextSpan(
                                      text: " / $unit",
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor
                                            .pricTextColor, // light orange
                                      ),
                                    ),
                                  ],
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: onAddTap,
                          child: Container(
                            width: 36.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              color: AppColor.primaryColor,
                              shape: BoxShape.circle,
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 10.h,
                                horizontal: 10.w,
                              ),
                              child: SvgPicture.asset(AppAssets.addIcon),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            PositionedDirectional(
              top: 8.h,
              start: 8.w,
              child: SvgPicture.asset(AppAssets.heartIcon),
              // IconButton(
              //   onPressed: onFavoriteTap,
              //   visualDensity: VisualDensity.compact,
              //   icon: Icon(
              //     isFavorite ? Icons.favorite : Icons.favorite_border,
              //     size: 18.r,
              //     color: isFavorite ? Colors.red : AppColor.blackFont,
              //   ),
              // ),
            ),
          ],
        ),
      ),
    );
  }
}
