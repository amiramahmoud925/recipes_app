import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipes_app/Provider/favorite_provider.dart';
import 'package:recipes_app/l10n/app_localizations.dart';

import '../Core/Utils/constant.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavoriteProvider>(context);
    
    return Scaffold(
      backgroundColor: kbackgroundColor,
      appBar: AppBar(
        backgroundColor: kbackgroundColor,
        title: Text(AppLocalizations.of(context)!.favorite , style: TextStyle(
          fontSize: 22 , fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
      ),
      body: provider.favorites.isEmpty
          ?  Center(
        child: Text(AppLocalizations.of(context)!.nofavorite,
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: provider.favorites.length,
        itemBuilder: (context, index) {
          final meal = provider.favorites[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10 , vertical: 5),
            child: Container(
              height: 90,width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 65 ,width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                          image: NetworkImage(meal.image!))
                    ),
                  ),
                  SizedBox(width: 10,),
                  Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(meal.title! , style: TextStyle(
                          fontSize: 19 , fontWeight: FontWeight.w600
                      ),),
                      SizedBox(height: 2,),
                      Text("${meal.category ?? ''} • ${meal.area ?? ''}"),
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.toggleFavorite(meal);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
