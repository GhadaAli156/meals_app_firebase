import 'package:flutter/material.dart';

import '../home_screen/widget/custom_grid.dart';
class FavouritScreen extends StatelessWidget {
  final List<Map> grid = [
    {
      'name':'Healthy Taco Salad with fresh vegetable',
      'image':'assets/food1.jpg'
    },
    {
      'name':'Japanese-style Pancakes Recipe',
      'image':'assets/food2.jpg'
    },
    {
      'name':'Healthy Taco Salad with fresh vegetable',
      'image':'assets/food1.jpg'
    },
    {
      'name':'Japanese-style Pancakes Recipe',
      'image':'assets/food2.jpg'
    },
    {
      'name':'Healthy Taco Salad with fresh vegetable',
      'image':'assets/food1.jpg'
    },
    {
      'name':'Japanese-style Pancakes Recipe',
      'image':'assets/food2.jpg'
    },
  ];
  FavouritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text('My Favourites'),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate:  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: grid.length,
              itemBuilder: (context, index) => CustomGrid(image: grid[index]['image'],text: grid[index]['name'],),)
          ],
        ),
      ),
    );
  }
}
