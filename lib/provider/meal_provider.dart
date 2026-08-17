import 'package:flutter/material.dart';
import 'package:khana_go/model/meal_model.dart';
import 'package:khana_go/model/recipe_detail_data.dart';
import 'package:khana_go/services/meal_service.dart';

class MealProvider extends ChangeNotifier {
  final MealService _mealService = MealService();

  final List<MealModel> _featuredMeals = [];

  MealModel? _randomMeal;

  List<MealModel> _categoryMeals = [];

  List<MealModel> get categoryMeals => _categoryMeals;

  MealModel? get randomMeal => _randomMeal;

  bool isLoading = false;

  List<MealModel> get featuredMeals => List.unmodifiable(_featuredMeals);

  Future<void> getRandomMeal() async {
    isLoading = true;
    notifyListeners();

    try {
      final meal = await _mealService.fetchRandomMeal();

      _randomMeal = meal;
    } catch (e) {
      debugPrint("MEAL ERROR: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getFeaturedMeals() async {
    try {
      final meals = await _mealService.fetchFeaturedMeals();

      _featuredMeals
        ..clear()
        ..addAll(meals);

      notifyListeners();
    } catch (e) {
      debugPrint("FEATURED MEALS ERROR: $e");
    }
  }

  Future<void> getMealsByCategory(String category) async {
    isLoading = true;
    notifyListeners();

    try {
      final meals = await _mealService.fetchMealsByCategory(category);

      _categoryMeals = meals;
    } catch (e) {
      debugPrint("CATEGORY MEALS ERROR: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<RecipeDetailData?> getMealDetails(String mealId) async {
    try {
      return await _mealService.fetchMealDetails(mealId);
    } catch (e) {
      debugPrint("MEAL DETAIL ERROR: $e");

      return null;
    }
  }
}
