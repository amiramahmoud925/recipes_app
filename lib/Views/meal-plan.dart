import 'package:flutter/material.dart';

import '../Core/Utils/constant.dart';
import '../l10n/app_localizations.dart';

class MealPlan extends StatefulWidget {
  const MealPlan({super.key});

  @override
  State<MealPlan> createState() => _MealPlanState();
}

class _MealPlanState extends State<MealPlan> {
  int selectedDay = DateTime.now().weekday % 7; // convert to 0-6 (Sun-Sat)
  final Map<int, List<Map<String, String>>> mealsByDay = {
    0: [
      {
        "title": "Greek Yogurt Bowl",
        "time": "08:00 AM",
        "type": "Breakfast",
        "image":
        "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&q=80"
      },
      {
        "title": "Grilled Chicken Salad",
        "time": "01:00 PM",
        "type": "Lunch",
        "image":
        "https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=800&q=80"
      },
    ],
    1: [
      {
        "title": "Oatmeal with Fruits",
        "time": "07:30 AM",
        "type": "Breakfast",
        "image":
        "https://images.unsplash.com/photo-1504754524776-8f4f37790ca0?w=800&q=80"
      },
      {
        "title": "Pasta Primavera",
        "time": "12:30 PM",
        "type": "Lunch",
        "image":
        "https://images.unsplash.com/photo-1525755662778-989d0524087e?w=800&q=80"
      },
      {
        "title": "Salmon & Veggies",
        "time": "08:00 PM",
        "type": "Dinner",
        "image":
        "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&q=80"
      },
    ],
    2: [],
    3: [],
    4: [],
    5: [],
    6: [],
  };

  List<String> weekDays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

  @override
  Widget build(BuildContext context) {
    final todayMeals = mealsByDay[selectedDay] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title:  Text(AppLocalizations.of(context)!.mealPlan),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: Colors.white,
            child: SizedBox(
              height: 72,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                scrollDirection: Axis.horizontal,
                itemCount: weekDays.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final isSelected = index == selectedDay;
                  return GestureDetector(
                    onTap: () => setState(() => selectedDay = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 14),
                      decoration: BoxDecoration(
                        color:
                        isSelected ? Colors.orange.shade100 : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: isSelected
                                ? Colors.orange
                                : Colors.grey.shade200,
                            width: isSelected ? 1.6 : 1),
                        boxShadow: isSelected
                            ? [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 6),
                          )
                        ]
                            : [],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            weekDays[index],
                            style: TextStyle(
                              fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? Colors.orange : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            getDateLabelForIndex(index),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Divider
          Divider(height: 1, color: Colors.grey.shade200),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Text(AppLocalizations.of(context)!.mealsFor(fullWeekDayName(selectedDay , context)),
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(AppLocalizations.of(context)!.items(todayMeals.length),
                  style: TextStyle(color: Colors.grey.shade600),
                )
              ],
            ),
          ),

          // Meals list
          Expanded(
            child: todayMeals.isEmpty
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.restaurant_menu,
                      size: 56, color: Colors.grey.shade400),
                   SizedBox(height: 12),
                  Text(AppLocalizations.of(context)!.noMeals,
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () => _openAddMealSheet(context),
                    icon: const Icon(Icons.add , color: kprimaryColor),
                    label:  Text(AppLocalizations.of(context)!.addMeal , style: TextStyle(
                      color: kprimaryColor
                    ),),

                  )
                ],
              ),
            )
                : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: todayMeals.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final meal = todayMeals[idx];
                return _MealCard(
                  title: meal["title"] ?? "Meal",
                  time: meal["time"] ?? "",
                  type: meal["type"] ?? "",
                  imageUrl: meal["image"] ?? "",
                  onTap: () {
                    // open meal details
                  },
                );
              },
            ),
          )
        ],
      ),

      // Floating add button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddMealSheet(context),
        label:  Text("Add" ,style: TextStyle(
          color: Colors.white
        ), ),
        icon: const Icon(Icons.add , color: Colors.white,),
        backgroundColor: kprimaryColor,
      ),
    );
  }

  // Helper: small readable date label (day number)
  String getDateLabelForIndex(int index) {
    // get current week's Sunday then add index days
    final today = DateTime.now();
    final sunday = today.subtract(Duration(days: today.weekday % 7));
    final date = sunday.add(Duration(days: index));
    return "${date.day}/${date.month}";
  }

  String fullWeekDayName(int index, BuildContext context) {
    switch (index) {
      case 0:
        return AppLocalizations.of(context)!.sunday;
      case 1:
        return AppLocalizations.of(context)!.monday;
      case 2:
        return AppLocalizations.of(context)!.tuesday;
      case 3:
        return AppLocalizations.of(context)!.wednesday;
      case 4:
        return AppLocalizations.of(context)!.thursday;
      case 5:
        return AppLocalizations.of(context)!.friday;
      case 6:
        return AppLocalizations.of(context)!.saturday;
      default:
        return "";
    }
  }

  void _openAddMealSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) {
        String title = "";
        String time = "";
        String type = AppLocalizations.of(context)!.breakfast;

        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 16, right: 16, top: 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 6,
                decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(6)),
              ),
              const SizedBox(height: 12),
               Text(AppLocalizations.of(context)!.addMeal, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextField(
                decoration:  InputDecoration(
                  prefixIcon: Icon(Icons.title , color: Colors.white,),
                    fillColor: Colors.grey[350],
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    labelText: "Title",
                  labelStyle: TextStyle(
                    color: Colors.white,
                  )
                ),
                onChanged: (v) => title = v,
              ),
              SizedBox(height: 7,),
              TextField(
                decoration:  InputDecoration(
                    prefixIcon: Icon(Icons.timer, color: Colors.white,),
                    fillColor: Colors.grey[350],
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    labelText: "Time",
                  labelStyle: TextStyle(
                  color: Colors.white,
                ),
              ),
                onChanged: (v) => time = v,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text("Type: "),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: type,
                    items:  [
                      DropdownMenuItem(value: AppLocalizations.of(context)!.breakfast, child: Text("Breakfast")),
                      DropdownMenuItem(value: AppLocalizations.of(context)!.lunch, child: Text("Lunch")),
                      DropdownMenuItem(value: AppLocalizations.of(context)!.dinner, child: Text("Dinner")),
                      DropdownMenuItem(value: AppLocalizations.of(context)!.snack, child: Text("Snack")),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        type = v;
                        // no setState inside bottomSheet closure; this is just a UI-only demo
                      }
                    },
                  )
                ],
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  // NOTE: UI-only demo: in a real app you'd add to provider/state and refresh.
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text("Meal added (demo)")),
                  );
                },
                child:  Text(AppLocalizations.of(context)!.save, style: TextStyle(
                  color: kprimaryColor,
                ),),
              ),
              const SizedBox(height: 18),
            ],
          ),
        );
      },
    );
  }
}

/// Small reusable meal card widget
class _MealCard extends StatelessWidget {
  final String title;
  final String time;
  final String type;
  final String imageUrl;
  final VoidCallback? onTap;

  const _MealCard({
    Key? key,
    required this.title,
    required this.time,
    required this.type,
    required this.imageUrl,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0.6,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          height: 96,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Row(
            children: [
              // Image
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  imageUrl,
                  width: 76,
                  height: 76,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 76,
                    height: 76,
                    color: Colors.grey.shade200,
                    child: Icon(Icons.fastfood, color: Colors.grey.shade500),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Title + meta
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 14, color: Colors.grey.shade600),
                        const SizedBox(width: 6),
                        Text(time, style: TextStyle(color: Colors.grey.shade600)),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(type, style: TextStyle(fontSize: 12, color: Colors.grey.shade800)),
                        ),
                      ],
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
}
