import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/resturant.dart';
import '../components/my_food_tile.dart';
import 'food_page.dart';

class MenuSearch extends SearchDelegate<void> {
  MenuSearch() : super(searchFieldLabel: 'Search meals');
  @override
  List<Widget> buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(
        tooltip: 'Clear',
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
          showSuggestions(context);
        },
      ),
  ];
  @override
  Widget buildLeading(BuildContext context) =>
      BackButton(onPressed: () => close(context, null));
  @override
  Widget buildSuggestions(BuildContext context) => buildResults(context);
  @override
  Widget buildResults(BuildContext context) {
    final words = query.trim().toLowerCase().split(RegExp(r'\s+'));
    final meals = context.read<Resturant>().menu.where((food) {
      final text = [
        food.name,
        food.category.name,
        food.description,
        ...food.availableAddons.map((a) => a.name),
      ].join(' ').toLowerCase();
      return words.every(text.contains);
    }).toList();
    if (meals.isEmpty)
      return const Center(
        child: Text('No matches. Try another meal or ingredient.'),
      );
    return ListView.builder(
      key: ValueKey(query),
      itemCount: meals.length,
      itemBuilder: (context, i) => MyFoodTile(
        food: meals[i],
        onTap: () {
          final nav = Navigator.of(context);
          close(context, null);
          nav.push(MaterialPageRoute(builder: (_) => FoodPage(food: meals[i])));
        },
      ),
    );
  }
}
