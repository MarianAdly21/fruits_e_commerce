import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:fruits_e_commerce/features/home/presentation/widgets/offer_banner.dart';

class OfferBannerList extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 324 / 158,
      child: PageView.builder(
        physics: const PageScrollPhysics(),
        scrollDirection: Axis.horizontal,
        controller: PageController(viewportFraction: 0.9),
        itemCount: 4,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: OffersBanner(),
          );
        },
      ),
    );
  }
}
