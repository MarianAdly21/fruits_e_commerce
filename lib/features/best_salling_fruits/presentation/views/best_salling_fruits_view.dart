import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:fruits_e_commerce/core/widgets/custom_app_bar.dart';
import 'package:fruits_e_commerce/core/widgets/notifi_icon_custom_widget.dart';
import 'package:fruits_e_commerce/core/widgets/product_item.dart';
import 'package:fruits_e_commerce/res/app_color.dart';

class BestSallingFruitsView extends StatelessWidget {
  const new({super.key});
  static const String routeName = "/best-salling-fruits-view";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "الأكثر مبيعًا",
        onTap: () => Navigator.pop(context),
        actions: [
          GestureDetector(onTap: () {}, child: NotifiIconCustomWidget()),
        ],
      ),
      body: _buildBody(),
    );
  }

  ///////////////////////////////////////////////////////////////
  //////////////////////helper widget///////////////////////////
  ///////////////////////////////////////////////////////////////
  Widget _buildBody() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      child: CustomScrollView(
        slivers: [
          _textHeader(),
          SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.h,
              crossAxisSpacing: 16.w,
              childAspectRatio: 0.7,
            ),
            delegate: SliverChildBuilderDelegate(childCount: 10, (
              context,
              index,
            ) {
              return ProductItem(
                imagePath: "assets/images/product.png",
                name: "تفاح",
                price: 10.0,
                unit: "الكيلو",
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _textHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(bottom: 8.h, top: 24.h),
        child: Text(
          "الأكثر مبيعًا",
          style: TextStyle(
            color: AppColor.blackFont,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
