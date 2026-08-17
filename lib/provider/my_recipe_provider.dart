import 'package:flutter/material.dart';

import 'package:khana_go/model/my_recipe_model.dart';
import 'package:khana_go/services/my_recipe_service.dart';

class MyRecipeProvider extends ChangeNotifier {
  final MyRecipeService _service = MyRecipeService();

  List<MyRecipeModel> _recipes = [];

  List<MyRecipeModel> get recipes => _recipes;

  bool isLoading = false;

  Future<void> getRecipes() async {
    // If recipes are already loaded, don't call GET again

    if (_recipes.isNotEmpty) {
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      _recipes = await _service.fetchRecipes();
    } catch (e) {
      debugPrint("GET RECIPES ERROR: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addRecipe({
    required String name,
    required List<String> ingredients,
    required List<String> instructions,
    String? localImage,
  }) async {
    try {
      final newRecipe = await _service.addRecipe(
        name: name,
        ingredients: ingredients,
        instructions: instructions,
      );

      // Keep the locally selected image.
      final recipeWithImage = MyRecipeModel(
        id: newRecipe.id,
        name: newRecipe.name,
        ingredients: newRecipe.ingredients,
        instructions: newRecipe.instructions,
        image: newRecipe.image,
        cuisine: newRecipe.cuisine,
        localImage: localImage,
      );

      _recipes.insert(0, recipeWithImage);

      notifyListeners();
    } catch (e) {
      debugPrint("ADD RECIPE ERROR: $e");
    }
  }

  Future<MyRecipeModel?> updateRecipe({
    required int id,
    required String name,
    required List<String> ingredients,
    required List<String> instructions,
    String? localImage,
  }) async {
    try {
      final updatedRecipe = await _service.updateRecipe(
        id: id,
        name: name,
        ingredients: ingredients,
        instructions: instructions,
      );

      // Create a new model while keeping our local image

      final recipeWithImage = MyRecipeModel(
        id: updatedRecipe.id,
        name: updatedRecipe.name,
        ingredients: updatedRecipe.ingredients,
        instructions: updatedRecipe.instructions,
        image: updatedRecipe.image,
        cuisine: updatedRecipe.cuisine,
        localImage: localImage,
      );

      // Find the existing recipe in Provider.
      final index = _recipes.indexWhere((recipe) => recipe.id == id);

      if (index != -1) {
        _recipes[index] = recipeWithImage;
      }
      notifyListeners();

      // Return the updated recipe to the edit screen
      return recipeWithImage;
    } catch (e) {
      debugPrint("UPDATE RECIPE ERROR: $e");

      return null;
    }
  }

  Future<bool> deleteRecipe(int id) async {
    try {
      await _service.deleteRecipe(id);

      _recipes.removeWhere((recipe) => recipe.id == id);

      notifyListeners();

      return true;
    } catch (e) {
      debugPrint("DELETE RECIPE ERROR: $e");

      return false;
    }
  }
}
