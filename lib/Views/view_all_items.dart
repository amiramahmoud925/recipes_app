import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:recipes_app/Core/Utils/constant.dart';
import 'package:recipes_app/Provider/favorite_provider.dart';
import 'package:recipes_app/Views/recipe_details_screen.dart';
import 'package:recipes_app/Widgets/icon-button.dart';
import 'package:recipes_app/l10n/app_localizations.dart';

import '../Widgets/meal_model.dart';

class ViewAllItems extends StatefulWidget {
  final String category;

  const ViewAllItems({
    super.key,
    this.category = "All",
  });

  @override
  State<ViewAllItems> createState() => _ViewAllItemsState();
}

class _ViewAllItemsState extends State<ViewAllItems> {
  List recipes = [];
  bool isLoading = true;
  String errorMessage = '';
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchRecipes();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchRecipes([String query = "chicken"]) async {
    final url = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=$query");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        recipes = (data["meals"] as List)
            .map((meal) => Meal.fromJson(meal))
            .toList();
        isLoading = false;
      });
    } else {
      setState(() {
        errorMessage = AppLocalizations.of(context)!.failedToLoad;
        isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      backgroundColor: kbackgroundColor,
      appBar: AppBar(
        backgroundColor: kbackgroundColor,
        elevation: 0,
        actions: [
          const SizedBox(width: 10),
          MyIconButton(
            icon: Icons.arrow_back_ios_new,
            pressed: () {
              Navigator.pop(context);
            },
          ),
          const Spacer(),
           Text(AppLocalizations.of(context)!.quickEasy,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          MyIconButton(
            icon: Iconsax.notification,
            pressed: () {},
          ),
          const SizedBox(width: 10)
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : errorMessage.isNotEmpty
            ? _buildErrorMessage()
            : recipes.isEmpty
            ?  Center(child: Text(AppLocalizations.of(context)!.noRecipesFound))
            : GridView.builder(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 0.7,
          ),
          itemCount: recipes.length,
            itemBuilder: (context, index) {
              final meal = recipes[index]; // meal is a Meal object
              final isFavorite = provider.isFavorite(meal.id);

              return GestureDetector(
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipeDetailsScreen(meal: meal),
                    ),
                  );
                },
                child: Hero(
                  tag: meal.image,
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                              child: Image.network(
                                meal.image,
                                fit: BoxFit.cover,
                                height: 120,
                                width: double.infinity,
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    provider.toggleFavorite(meal);
                                  },
                                  child: Icon(
                                    isFavorite ? Iconsax.heart5 : Iconsax.heart,
                                    color: isFavorite ? Colors.red : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            meal.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            meal.category ?? "",
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text("${meal.area ?? ''}",
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 50, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600], fontSize: 16),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _fetchRecipes,
            style: ElevatedButton.styleFrom(
              backgroundColor: kprimaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child:  Text(AppLocalizations.of(context)!.tryAgain,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
