import 'package:flutter/material.dart';

import 'package:khana_go/model/category_model.dart';
import 'package:khana_go/services/category_service.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryService _categoryService = CategoryService();

  List<CategoryModel> _categories = [];
  List<CategoryModel> get categories => _categories;

  bool isLoading = false;

  Future<void> getCategories() async {
    isLoading = true;
    notifyListeners();

    try {
      final categories = await _categoryService.fetchCategories();

      _categories = categories;
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
