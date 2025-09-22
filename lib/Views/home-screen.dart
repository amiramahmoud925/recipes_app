import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:iconsax/iconsax.dart';
import 'package:recipes_app/Core/Utils/constant.dart';
import 'package:recipes_app/Views/view_all_items.dart';
import 'package:recipes_app/Widgets/icon-button.dart';
import 'package:recipes_app/Widgets/home-banner.dart';

import '../l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String category = "All";
  final CollectionReference CategoriesItems =
  FirebaseFirestore.instance.collection("App-category");

  List recipes = [];

  Future<void> fetchRecipes([String query = "chicken"]) async {
    final url = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=$query");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        recipes = data["meals"] ?? [];
      });
    } else {
      throw Exception(AppLocalizations.of(context)!.failedToLoad);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(AppLocalizations.of(context)!.whatCooking, style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 32,
                            height: 1,
                          ),
                        ),
                        const Spacer(),
                        MyIconButton(icon: Iconsax.notification,
                          pressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    TextField(
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          fetchRecipes(value);
                        }
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: const Icon(Icons.search),
                        hintText: AppLocalizations.of(context)!.searchRecipes,
                        hintStyle: const TextStyle(color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // ---------------- BANNER ----------------
                    const HomeBanner(),
                    const SizedBox(height: 20),

                    // ---------------- CATEGORIES ----------------
                    const Text(
                      "Categories",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _selectcategory(),
                    const SizedBox(height: 20),

                    // ---------------- RECIPES ----------------
                    Row(
                      children: [
                         Text(AppLocalizations.of(context)!.quickEasy,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> ViewAllItems())
                            );
                          },
                          child: Text(AppLocalizations.of(context)!.viewAll, style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: kBannarColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: recipes.length,
                        itemBuilder: (context, index) {
                          final meal = recipes[index];
                          final isFavorite = meal["_isFavorite"] ?? false;
                          return Container(
                            width: 160,
                            margin: const EdgeInsets.only(right: 15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 5,
                                  offset: Offset(2, 2),
                                )
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                                      child: Image.network(
                                        meal["strMealThumb"],
                                        fit: BoxFit.cover, height: 120,
                                        width: double.infinity,
                                      ),
                                    ),
                                    Positioned(
                                      top: 5, right: 5,
                                      child: CircleAvatar(
                                        radius: 18,
                                        backgroundColor: Colors.white,
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              meal["_isFavorite"] = !isFavorite;
                                            });
                                          },
                                          child: Icon(
                                            isFavorite
                                                ? Iconsax.heart5
                                                : Iconsax.heart,
                                            color:
                                            isFavorite ? Colors.red : Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    meal["strMeal"], maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    meal["strCategory"] ?? "",
                                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                  ),
                                ),
                              ],
                            ),

                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- FIREBASE CATEGORIES ----------------
  StreamBuilder<QuerySnapshot<Object?>> _selectcategory() {
    return StreamBuilder(
      stream: CategoriesItems.snapshots(),
      builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.hasError) {
          return  Text(AppLocalizations.of(context)!.somethingWrong);
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return  Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return  Text(AppLocalizations.of(context)!.noCategories);
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              snapshot.data!.docs.length,
                  (index) {
                var data = snapshot.data!.docs[index].data() as Map<String, dynamic>;
                var name = data["name"] ?? "No Name";

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      category = name;
                    });
                    fetchRecipes(name); // filter by category
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: category == name ? kprimaryColor : Colors.white,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    margin: const EdgeInsets.only(right: 20),
                    child: Text(
                      name,
                      style: TextStyle(
                        color: category == name ? Colors.white : Colors.grey.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
