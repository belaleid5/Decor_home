import 'package:flutter/material.dart';

class CustomCartViewBody extends StatelessWidget {
  const CustomCartViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('Cart'),
          centerTitle: true,
          floating: true,
          snap: true,
          actions: [
            IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                // Handle delete action
              },
            ),
          ],
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => ListTile(
              title: Text('Item $index'),
              subtitle: Text('Description of item $index'),
            ),
            childCount: 20, // Example item count
          ),
        ),
      ],
    );
  }
}