import 'package:flutter/material.dart';
import 'package:recipes_app/Core/Utils/constant.dart';
import 'package:recipes_app/Views/favorite-screen.dart';
import 'package:recipes_app/Views/home-screen.dart';
import 'package:recipes_app/Views/meal-plan.dart';
import 'package:recipes_app/Views/setting-screen.dart';

import '../l10n/app_localizations.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectindex = 0;

  final List<Widget> pages = [
    const HomeScreen(),
    const FavoriteScreen(),
    const MealPlan(),
    const Setting(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      // Scaffold background will auto switch in dark mode
      backgroundColor: theme.scaffoldBackgroundColor,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectindex,
        onTap: (value) {
          setState(() {
            _selectindex = value;
          });
        },
        type: BottomNavigationBarType.fixed, // to show icon and label

        // ✅ use theme colors instead of hardcoding
        backgroundColor: theme.bottomNavigationBarTheme.backgroundColor ?? theme.colorScheme.surface,
        elevation: 0,
        unselectedItemColor: theme.unselectedWidgetColor,
        selectedItemColor: kBannarColor,
        iconSize: 28,

        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: AppLocalizations.of(context)!.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite),
            label: AppLocalizations.of(context)!.favorite,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.edit_calendar_sharp),
            label: AppLocalizations.of(context)!.mealPlan,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: AppLocalizations.of(context)!.setting,
          ),
        ],
      ),
      body: pages[_selectindex],
    );
  }
}

