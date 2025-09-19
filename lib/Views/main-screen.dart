import 'package:flutter/material.dart';
import 'package:recipes_app/Core/Utils/constant.dart';
import 'package:recipes_app/Views/favorite-screen.dart';
import 'package:recipes_app/Views/home-screen.dart';
import 'package:recipes_app/Views/meal-plan.dart';
import 'package:recipes_app/Views/setting-screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectindex = 0;

  final List<Widget> pages = [
    HomeScreen(),
    FavoriteScreen(),
    MealPlan(),
    Setting(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectindex,
        onTap: (value) {
          setState(() {
            _selectindex = value; 
          });
        },
        type: BottomNavigationBarType.fixed, // to show icon and label
        backgroundColor: Colors.white,
        elevation: 0,
        unselectedItemColor: Colors.grey,
        selectedItemColor: kBannarColor,
        iconSize: 28,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_calendar_sharp),
            label: 'Meal Plan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Setting',
          ),
        ],
      ),
      body: pages[_selectindex],
    );
  }
}
