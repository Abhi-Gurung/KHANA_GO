import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:khana_go/model/meal_model.dart';
import 'package:khana_go/model/recipe_detail_data.dart';

class MealService {
  static const String randomUrl =
      "https://www.themealdb.com/api/json/v1/1/random.php";

  Future<MealModel> fetchRandomMeal() async {
    final response = await http.get(Uri.parse(randomUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meal = data["meals"][0];

      return MealModel.fromJson(meal);
    }
    throw Exception("Failed to load random meal");
  }

  Future<List<MealModel>> fetchFeaturedMeals() async {
    final meals = <MealModel>[];

    for (int i = 0; i < 3; i++) {
      final response = await http.get(Uri.parse(randomUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final meal = data["meals"][0];

        meals.add(MealModel.fromJson(meal));
      }
    }

    return meals;
  }

  // Service for retrieving the category meals
  Future<List<MealModel>> fetchMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse(
        "https://www.themealdb.com/api/json/v1/1/filter.php?c=$category",
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data["meals"] as List;

      return meals.map((meal) => MealModel.fromJson(meal)).toList();
    }

    throw Exception("Failed to load meals by category");
  }

  Future<RecipeDetailData> fetchMealDetails(String mealId) async {
    final response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/lookup.php?i=$mealId"),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to load meal details");
    }

    final data = jsonDecode(response.body);
    final meal = data["meals"][0];
    final List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = meal["strIngredient$i"];
      final measure = meal["strMeasure$i"];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        final ingredientText =
            measure != null && measure.toString().trim().isNotEmpty
            ? "${measure.toString().trim()} ${ingredient.toString().trim()}"
            : ingredient.toString().trim();

        ingredients.add(ingredientText);
      }
    }

    final instructionsText = meal["strInstructions"] ?? "";
    final List<String> instructions = instructionsText
        .toString()
        .split("\n")
        .map((instruction) => instruction.trim())
        .where((instruction) => instruction.isNotEmpty)
        .toList();

    return RecipeDetailData(
      id: int.tryParse(meal["idMeal"]?.toString() ?? "") ?? 0,
      name: meal["strMeal"] ?? "",
      image: meal["strMealThumb"] ?? "",
      ingredients: ingredients,
      instructions: instructions,
      category: meal["strCategory"] ?? "",
      isMyRecipe: false,
      isLocalImage: false,
      source: "mealdb",
    );
  }
}
