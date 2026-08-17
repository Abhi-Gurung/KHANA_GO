import 'package:flutter/material.dart';
import 'package:khana_go/app/khana_go_app.dart';
import 'package:khana_go/provider/auth_provider.dart';
import 'package:khana_go/provider/category_provider.dart';
import 'package:khana_go/provider/favourite_provider.dart';
import 'package:khana_go/provider/meal_provider.dart';
import 'package:khana_go/provider/my_recipe_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MealProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => MyRecipeProvider()),
        ChangeNotifierProvider(create: (_) => FavouriteProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const KhanaGoApp(),
    ),
  );
}
