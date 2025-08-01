import 'package:decor_app/core/extention/main_carousel_slider.dart';
import 'package:decor_app/core/utils/app_color.dart';
import 'package:decor_app/core/utils/app_text.dart';
import 'package:flutter/material.dart';

class CustomTabBarScrollingItems extends StatelessWidget {
  const CustomTabBarScrollingItems({super.key, required this.products,});

  final List<dynamic> products;


  @override
  Widget build(BuildContext context) {
    return MainCarouselSlider(
      items:
          products
              .map(
                (item) => Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.name,
                      style: AppTextStyles.poppins14(context).copyWith(
                        color: AppColor.insideColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(
                      height: 30,
                      child: VerticalDivider(
                        thickness: 1,
                        color: AppColor.primaryColor,
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
      options: CarouselOptions(viewportFraction: 1 / 2.7, height: 50),
    );
  }
}
