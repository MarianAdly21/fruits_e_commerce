import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:fruits_e_commerce/features/home/presentation/widgets/offer_banner.dart';

class OfferBannerList extends StatefulWidget {
  const new({super.key});

  @override
  State<OfferBannerList> createState() => _OfferBannerListState();
}

class _OfferBannerListState extends State<OfferBannerList> {
  late final PageController _pageController;
  final int _itemCount = 4;
  @override
  void initState() {
    _pageController = PageController(
      viewportFraction: 0.9,
      initialPage: _itemCount ~/ 2,
    );
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 324 / 158,
      child: PageView.builder(
        physics: const PageScrollPhysics(),
        scrollDirection: Axis.horizontal,
        controller: _pageController,
        itemCount: _itemCount,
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
