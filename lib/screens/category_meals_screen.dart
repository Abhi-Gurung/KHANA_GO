import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/model/category_model.dart';
import 'package:khana_go/provider/meal_provider.dart';
import 'package:khana_go/screens/recipe_detail_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  final CategoryModel category;

  const CategoryMealsScreen({super.key, required this.category});
  @override
  State<CategoryMealsScreen> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MealProvider>().getMealsByCategory(widget.category.name);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mealProvider = context.watch<MealProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF4EA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF4EA),
        elevation: 0,
        title: Text(
          widget.category.name,
          style: const TextStyle(
            color: Color(0xFFAE3200),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: mealProvider.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF7622)),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: mealProvider.categoryMeals.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 18,
                childAspectRatio: 0.72,
              ),

              itemBuilder: (context, index) {
                final meal = mealProvider.categoryMeals[index];

                return GestureDetector(
                  onTap: () async {
                    final recipe = await context
                        .read<MealProvider>()
                        .getMealDetails(meal.id);

                    if (recipe != null && context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RecipeDetailScreen(recipe: recipe),
                        ),
                      );
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Food image
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(18),
                            ),
                            child: Image.network(
                              meal.image,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: const Color(0xFFF0F0F0),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.image_not_supported_outlined,
                                    color: Colors.grey,
                                    size: 35,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        // Food information
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            meal.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF32343E),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
