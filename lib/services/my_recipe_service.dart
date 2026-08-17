import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:khana_go/model/my_recipe_model.dart';

class MyRecipeService {
  final String baseUrl = "https://dummyjson.com/recipes";

  Future<List<MyRecipeModel>> fetchRecipes() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List recipes = data["recipes"];

      return recipes.map((recipe) => MyRecipeModel.fromJson(recipe)).toList();
    } else {
      throw Exception("Failed to load recipes: ${response.statusCode}");
    }
  }

  Future<MyRecipeModel> addRecipe({
    required String name,
    required List<String> ingredients,
    required List<String> instructions,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "ingredients": ingredients,
        "instructions": instructions,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return MyRecipeModel.fromJson(data);
    } else {
      throw Exception("Failed to add recipe: ${response.statusCode}");
    }
  }

  

  Future<MyRecipeModel> updateRecipe({
    required int id,
    required String name,
    required List<String> ingredients,
    required List<String> instructions,
  }) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "ingredients": ingredients,
        "instructions": instructions,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return MyRecipeModel.fromJson(data);
    } else {
      throw Exception("Failed to update recipe: ${response.statusCode}");
    }
  }

  Future<void> deleteRecipe(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));

    if (response.statusCode == 200) {
      return;
    } else {
      throw Exception("Failed to delete recipe: ${response.statusCode}");
    }
  }
}
