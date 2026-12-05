import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:fruits_e_commerce/core/widgets/app_search_text_field.dart';
import 'package:fruits_e_commerce/core/widgets/custom_bottom_nav_bar.dart.dart';
import 'package:fruits_e_commerce/features/best_salling_fruits/presentation/views/best_salling_fruits_view.dart';
import 'package:fruits_e_commerce/features/home/presentation/widgets/custom_home_app_bar.dart';
import 'package:fruits_e_commerce/features/home/presentation/widgets/offer_banner_list.dart';
import 'package:fruits_e_commerce/core/widgets/product_item.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class HomeView extends StatefulWidget {
  const new({super.key});
  static const String routeName = "/home-view";

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            top: 16.h,
            start: 16.w,
            end: 16.w,
          ),
          child: _buildBody(),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
      ),
    );
  }

  //////////////////////////////////////////////////////////////
  ///////////////////helper widget///////////////////////////////
  //////////////////////////////////////////////////////////////

  Widget _buildBody() {
    return Column(
      children: [
        CustomHomeAppBar(),
        SizedBox(height: 16.h),
        AppSearchTextField(),
        SizedBox(height: 12.h),
        _buildGridViewSection(),
      ],
    );
  }

  Widget _buildGridViewSection() {
    return Expanded(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: OfferBannerList()),
          SliverToBoxAdapter(child: SizedBox(height: 12.h)),
          SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الأكثر مبيعًا",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColor.blackFont,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      BestSallingFruitsView.routeName,
                    );
                  },
                  child: Text(
                    "المزيد",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColor.smallTextColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8.h,
                crossAxisSpacing: 16.w,
                childAspectRatio: 163 / 214,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                return ProductItem(
                  imagePath: "assets/images/product.png",
                  name: "name",
                  price: 199,
                );
              },
            ),
          ),

          // SliverToBoxAdapter(
          //   child: Column(
          //     children: [
          //       OfferBannerList(),
          //       //   OffersBanner(),
          //       SizedBox(height: 12.h),
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           Text(
          //             "الأكثر مبيعًا",
          //             style: TextStyle(
          //               fontSize: 16,
          //               fontWeight: FontWeight.bold,
          //               color: AppColor.blackFont,
          //             ),
          //           ),
          //           InkWell(
          //             onTap: () {},
          //             child: Text(
          //               "المزيد",
          //               style: TextStyle(
          //                 fontSize: 13,
          //                 fontWeight: FontWeight.w400,
          //                 color: AppColor.smallTextColor,
          //               ),
          //             ),
          //           ),
          //         ],
          //       ),
          //       GridView.builder(
          //         padding: EdgeInsets.symmetric(vertical: 8.h),
          //         shrinkWrap: true,
          //         physics: NeverScrollableScrollPhysics(),
          //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //           crossAxisCount: 2,
          //           mainAxisSpacing: 8.h,
          //           crossAxisSpacing: 16.w,
          //           childAspectRatio: 163 / 214,
          //         ),
          //         itemCount: 4,
          //         itemBuilder: (context, index) {
          //           return ProductItem(
          //             imagePath: "assets/images/product.png",
          //             name: "name",
          //             price: 199,
          //           );
          //         },
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}
