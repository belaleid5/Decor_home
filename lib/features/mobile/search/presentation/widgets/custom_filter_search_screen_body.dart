import 'package:decor_app/core/utils/enums.dart';
import 'package:decor_app/core/widget/custom_app_bar_search.dart';
import 'package:decor_app/core/widget/custom_tab_bar_scrolling_items.dart';
import 'package:decor_app/features/mobile/search/presentation/blocs/search_cubit.dart';
import 'package:decor_app/features/mobile/search/presentation/blocs/search_state.dart';
import 'package:decor_app/features/mobile/search/presentation/widgets/custom_sliver_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomFilterSearchScreenBody extends StatelessWidget {
  const CustomFilterSearchScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        CustomAppBarSearch(titleAppBar: 'Auxiliary furniture'),
        SliverToBoxAdapter(child: SizedBox(height: 20)),
        SliverToBoxAdapter(
          child: BlocBuilder<SearchCubit, SearchState>(
            builder: (context, state) {
              if (state.searchStatus != RequestState.loaded ||
            state.searchEntity == null) {
          return SizedBox.shrink();
        }
        final products = state.searchEntity!.items;
        if (products.isEmpty) {
          return SizedBox.shrink();
        }
                return CustomTabBarScrollingItems(products: products);
            },
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 20)),
        CustomSliverGridView(),
      ],
    );
  }
}
