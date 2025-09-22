import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:recipes_app/Provider/favorite_provider.dart';
import 'package:recipes_app/Provider/quantity.dart';
import 'package:recipes_app/Widgets/quantity_increment_decrement.dart';
import '../Core/Utils/constant.dart';
import '../Widgets/icon-button.dart';
import '../Widgets/meal_model.dart';
import 'package:recipes_app/Views/cooking_instructions_screen.dart';

import '../l10n/app_localizations.dart';


class RecipeDetailsScreen extends StatefulWidget {
  final Meal meal;

  const RecipeDetailsScreen({super.key, required this.meal});

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavoriteProvider>(context);
    final quantity = Provider.of<QuantityProvider>(context);
    final meal = widget.meal;
    final isFavorite = provider.isFavorite(meal.id);

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kprimaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ), ),
                onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CookingInstructionsScreen(meal: meal),
                      ),
                    );
                },
                child:  Text( AppLocalizations.of(context)!.startCooking,
                  style: TextStyle(color: Colors.white,
                      fontSize: 18), ), ), ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 26,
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
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Hero(
                  tag: meal.image,
                  child: Container(
                    height: 400,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(meal.image),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 10,
                  left: 10,
                  child: Row(
                    children: [
                      MyIconButton(
                        icon: Icons.arrow_back,
                        pressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const Spacer(),
                      MyIconButton(
                        icon: Icons.notifications,
                        pressed: () {},
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 380,
                  right: 0,
                  left: 0,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Center(
              child: Container(
                height: 8,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                    Text(
                    meal.category ?? "",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                 SizedBox(width: 10,),
                 Text("${meal.area ?? ''}",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(AppLocalizations.of(context)!.business,
                      style: TextStyle(fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange[700],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                 Row(
                   children: [
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(AppLocalizations.of(context)!.ingredients,
                           style: TextStyle(
                             color: Colors.black, fontSize: 20,
                             fontWeight: FontWeight.bold,
                           ),
                         ),
                         const SizedBox(height: 5),
                          Text(AppLocalizations.of(context)!.howManyServings,
                           style: TextStyle(color: Colors.grey, fontSize: 14),
                         ),
                       ],
                     ),
                     Spacer(),
                     QuantityIncrementDecrement(
                       currentNumber: quantity.currentNumber,
                       OnAdd: () => quantity.OnAdd(),
                       OnRemove: () => quantity.OnRemove(),
                     ),
                   ],
                 ),
                   SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: NetworkImage(meal.image),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              meal.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


