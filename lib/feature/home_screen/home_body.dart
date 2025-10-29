import 'package:flutter/material.dart';
import 'package:lap14/feature/home_screen/widget/custom_grid.dart';
import 'package:lap14/feature/home_screen/widget/custom_text_button.dart';

import '../../core/color_manager.dart';
class HomeBody extends StatelessWidget {
  HomeBody({super.key});
  final List<Map> category = [
    {
      'name': 'BreakFast',
      'isSelect': true
    },
    {
      'name': 'Lunch',
      'isSelect': false
    },
    {
      'name': 'Dinner',
      'isSelect': false
    },
    {
      'name': 'BreakFast',
      'isSelect': false
    },
    {
      'name': 'Lunch',
      'isSelect': false
    },
    {
      'name': 'Dinner',
      'isSelect': false
    },
    {
      'name': 'BreakFast',
      'isSelect': false
    },
    {
      'name': 'Lunch',
      'isSelect': false
    },
    {
      'name': 'Dinner',
      'isSelect': false
    }
  ];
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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Category',style: TextStyle(fontSize: 20),),
                Text('See All',style: TextStyle(color: ColorManager.primaryColor),)
              ],
            ),
            SizedBox(height: 16,),
            SizedBox(
              height: 41,
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(width: 16,),
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: category.length,
                itemBuilder: (context, index) {
                  return CustomTextButton(text: category[index]['name'],isSelect: category[index]['isSelect'],);

                },),
            ),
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
