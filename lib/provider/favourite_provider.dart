import 'package:flutter/material.dart';

import 'package:khana_go/model/favourite_recipe_model.dart';

class FavouriteProvider extends ChangeNotifier {
  final List<FavouriteRecipeModel> _favourites = [];

  List<FavouriteRecipeModel> get favourites => List.unmodifiable(_favourites);

  bool isFavourite({required int id, required String source}) {
    return _favourites.any(
      (recipe) => recipe.id == id && recipe.source == source,
    );
  }

  void addFavourite(FavouriteRecipeModel recipe) {
    // Prevent duplicate favourites.
    if (isFavourite(id: recipe.id, source: recipe.source)) {
      return;
    }

    _favourites.add(recipe);
    notifyListeners();
  }

  void removeFavourite({required int id, required String source}) {
    _favourites.removeWhere(
      (recipe) => recipe.id == id && recipe.source == source,
    );

    notifyListeners();
  }

  void toggleFavourite(FavouriteRecipeModel recipe) {
    if (isFavourite(id: recipe.id, source: recipe.source)) {
      removeFavourite(id: recipe.id, source: recipe.source);
    } else {
      addFavourite(recipe);
    }
  }
}
