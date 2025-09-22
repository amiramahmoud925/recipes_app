import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Core/Utils/constant.dart';
import '../Provider/theme_provider.dart';
import '../Widgets/meal_model.dart';
import '../l10n/app_localizations.dart';

class CookingInstructionsScreen extends StatelessWidget {
  final Meal meal;

  const CookingInstructionsScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final List<String> cookingSteps = [
      AppLocalizations.of(context)!.step1,
      AppLocalizations.of(context)!.step2,
      AppLocalizations.of(context)!.step3,
      AppLocalizations.of(context)!.step4,
      AppLocalizations.of(context)!.step5,
      AppLocalizations.of(context)!.step6,
      AppLocalizations.of(context)!.step7,
    ];

    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title:  Text(AppLocalizations.of(context)!.cookingInstructions),
        backgroundColor: kprimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Recipe image and title
          Container(
            height: 200, width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(meal.image),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                ),
              ),
              padding: const EdgeInsets.all(16),
              alignment: Alignment.bottomLeft,
              child: Text(meal.title, style: const TextStyle(
                  color: Colors.white, fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Cooking steps
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cookingSteps.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Step number
                        Container(
                          width: 30, height: 30,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: kprimaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: Text('${index + 1}',
                            style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Step instruction
                        Expanded(
                          child: Text(cookingSteps[index],
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: Text(AppLocalizations.of(context)!.backToRecipe),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kprimaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // Mark as completed functionality
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.green,
                          content: Text(AppLocalizations.of(context)!.recipeCompleted),
                      duration: Duration(seconds: 3),
                        ),
                      );
                    },
                    child:Text(AppLocalizations.of(context)!.markAsCompleted),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}