import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lap14/feature/favourit_screen/favourit_screen.dart';
import 'package:lap14/feature/home_screen/home_body.dart';
import '../../core/color_manager.dart';
import '../profile_screen/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Widget> pages = [
    HomeBody(),
    FavouritScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Icon(Icons.light_mode,color: ColorManager.primaryColor,),
              SizedBox(width: 16,),
              Text('Good Morning'),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Icon(CupertinoIcons.cart),
            )
          ],
        ),
        body: pages[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
            currentIndex: currentIndex,
            onTap: (value) {
            setState(() {
              currentIndex = value;
            });
            },
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.favorite),label: 'Favourites'),
              BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Profile'),
            ]
        ),
      ),

    );
  }
}




