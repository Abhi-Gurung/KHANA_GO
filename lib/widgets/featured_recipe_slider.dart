import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/provider/meal_provider.dart';
import 'package:khana_go/model/meal_model.dart';
import 'package:khana_go/screens/recipe_detail_screen.dart';

class FeaturedRecipeSlider extends StatefulWidget {
  const FeaturedRecipeSlider({super.key});

  @override
  State<FeaturedRecipeSlider> createState() => _FeaturedRecipeSliderState();
}

class _FeaturedRecipeSliderState extends State<FeaturedRecipeSlider> {
  final PageController _pageController = PageController();

  Future<void> openMealDetails(MealModel meal) async {
    final provider = context.read<MealProvider>();

    final details = await provider.getMealDetails(meal.id);

    if (!mounted) {
      return;
    }

    if (details == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to load recipe details")),
      );

      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetailScreen(recipe: details),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mealProvider = context.watch<MealProvider>();
    final meals = mealProvider.featuredMeals;

    if (meals.isEmpty) {
      return const SizedBox(
        height: 190,

        child: Center(child: CircularProgressIndicator()),
      );
    }

    // Slider

    return SizedBox(
      height: 190,

      child: PageView.builder(
        controller: _pageController,
        itemCount: meals.length,
        itemBuilder: (context, index) {
          final meal = meals[index];
          // MAKE EACH SLIDE CLICKABLE

          return GestureDetector(
            onTap: () {
              openMealDetails(meal);
            },

            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage(meal.image),
                  fit: BoxFit.cover,
                ),
              ),

              child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    meal.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
