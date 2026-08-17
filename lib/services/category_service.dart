import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:khana_go/model/category_model.dart';

class CategoryService {
  static const String categoriesUrl =
   "https://www.themealdb.com/api/json/v1/1/categories.php";

   Future<List<CategoryModel>> fetchCategories() async {
    final response = await http.get(
      Uri.parse(categoriesUrl),
    );

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);

      final List categories = data["categories"];

      return categories.map((category) => CategoryModel.fromJson(category)).toList();
    }
    throw Exception("Failed to load Categories");
   }
}