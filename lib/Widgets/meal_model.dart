class Meal {
  final String id;
  final String title;
  final String image;
  final String? category;
  final String? area;
  final String? instructions;
  final String? alternate;

  Meal({
    required this.id,
    required this.title,
    required this.image,
    this.category,
    this.area,
    this.instructions,
    this.alternate,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json["idMeal"],
      title: json["strMeal"],
      image: json["strMealThumb"],
      category: json["strCategory"],
      area: json["strArea"],
      instructions: json["strInstructions"],
      alternate: json["strMealAlternate"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "image": image,
      "category": category,
      "area": area,
      "instructions": instructions,
      "alternate": alternate,
    };
  }
}
