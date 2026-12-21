import 'package:flutter/material.dart';

import '../pages/cart_page.dart';
import '../pages/menu_search.dart';

class MySliverAppBar extends StatelessWidget {
  final Widget child;
  final Widget title;

  const MySliverAppBar({super.key, required this.child, required this.title});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 340,
      collapsedHeight: 120,
      floating: false,
      pinned: true,
      actions: [
        IconButton(
          tooltip: 'Search meals',
          icon: const Icon(Icons.search),
          onPressed: () =>
              showSearch<void>(context: context, delegate: MenuSearch()),
        ),
        IconButton(
          icon: Icon(Icons.shopping_cart_outlined),
          onPressed: () {
            // go to cart page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          },
        ),
      ],
      backgroundColor: Theme.of(context).colorScheme.background,
      foregroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: Text('Sunset Diner'),
      flexibleSpace: FlexibleSpaceBar(
        background: Padding(padding: EdgeInsets.only(bottom: 50), child: child),
        title: title,
        centerTitle: true,
        titlePadding: EdgeInsets.only(left: 0, right: 0, top: 0),
        expandedTitleScale: 1,
      ),
    );
  }
}
