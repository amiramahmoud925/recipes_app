import 'package:flutter/material.dart';

import 'package:recipes_app/Widgets/meal_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Meal> _favoriteItems = [];

  List<Meal> get favorites => _favoriteItems;

  void toggleFavorite(Meal meal) {
    final existingIndex =
    _favoriteItems.indexWhere((item) => item.id == meal.id);

    if (existingIndex >= 0) {
      _favoriteItems.removeAt(existingIndex);
    } else {
      _favoriteItems.add(meal);
    }
    notifyListeners();
  }

  bool isFavorite(String mealId) {
    return _favoriteItems.any((item) => item.id == mealId);
  }
}
