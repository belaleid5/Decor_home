import 'package:decor_app/core/widget/custom_app_bar_search.dart';
import 'package:decor_app/core/widget/custom_tab_bar_scrolling_items.dart';
import 'package:flutter/material.dart';

class SpecialOffersBody extends StatelessWidget {
   SpecialOffersBody({super.key});

  List<String> products = ["beala", "karim", "kazzim"];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        CustomAppBarSearch(titleAppBar: 'Special Offer'),
        SliverToBoxAdapter(child: SizedBox(height: 20)),
        SliverToBoxAdapter(child: CustomTabBarScrollingItems(products: products)),
        SliverToBoxAdapter(child: SizedBox(height: 20)),
       // CustomSliverGridView(),
      ],
    );
  }
}
