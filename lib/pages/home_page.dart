import 'package:delivery_app/components/my_tab_bar.dart';
import 'package:delivery_app/models/food.dart';
import 'package:delivery_app/models/resturant.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../components/my_current_location.dart';
import '../components/my_description_box.dart';
import '../components/my_drawer.dart';
import '../components/my_food_tile.dart';
import '../components/my_sliver_app_bar.dart';
import 'food_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {

  // tab controller
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // ✅ إصلاح: vsync لازم يكون this مش ScrollableState()
    _tabController = TabController(length: FoodCategory.values.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // sort out and return a list of food items that elong to a specific category
  List<Food> _filterMenuByCategory(FoodCategory category , List<Food> fullMenu){
    return fullMenu.where((food) => food.category == category).toList();
  }

  // return list of foods in given category
  List<Widget> getFoodInThisCategory(List<Food> fullMenu){
    return FoodCategory.values.map((Category) {
      // get gategory menu
      List<Food> categoryMenu = _filterMenuByCategory(Category, fullMenu);

      return ListView.builder(
        itemCount: categoryMenu.length,
        
        padding: EdgeInsets.zero,
        itemBuilder:(context, index) {
          // get individual food 
          final food = categoryMenu[index];
          
          // return food tile UI
          return MyFoodTile(
            food: food,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FoodPage(food: food),
              )
            )
          );
        },
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          MySliverAppBar(
            title: MyTabBar(tabController: _tabController ,),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Divider(
                  indent: 25,
                  endIndent: 25,
                  color: Theme.of(context).colorScheme.secondary,
                ),

                // switch
                MyCurrentLocation(),

                // description box
                MyDescriptionBox(),
              ]
              
            ),
          )
        ],
        body: Consumer<Resturant>(
          builder: (context, Resturant, child) => TabBarView(
          controller: _tabController,
          children: getFoodInThisCategory(Resturant.menu),
          ),
        ),
      ),
    );
  }
}