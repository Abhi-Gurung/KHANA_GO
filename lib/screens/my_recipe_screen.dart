import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/provider/my_recipe_provider.dart';
import 'package:khana_go/screens/add_recipe_screen.dart';
import 'package:khana_go/screens/recipe_detail_screen.dart';
import 'package:khana_go/model/recipe_detail_data.dart';

class MyRecipeScreen extends StatefulWidget {
  const MyRecipeScreen({super.key});

  @override
  State<MyRecipeScreen> createState() => _MyRecipeScreenState();
}

class _MyRecipeScreenState extends State<MyRecipeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MyRecipeProvider>().getRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyRecipeProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF4EA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFFFF4EA),
        elevation: 0,
        title: const Text(
          "My Recipes",
          style: TextStyle(
            color: Color(0xFF9A3F13),
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddRecipeScreen(),
                ),
              );
            },

            icon: const Icon(Icons.add, color: Color(0xFFFF7622)),
          ),

          const SizedBox(width: 10),
        ],
      ),

      body: provider.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF7622)),
            )
          : provider.recipes.isEmpty
          ? const Center(
              child: Text(
                "No recipes found",

                style: TextStyle(color: Color(0xFF646982), fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(15),

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.75,
              ),

              itemCount: provider.recipes.length,

              itemBuilder: (context, index) {
                final recipe = provider.recipes[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecipeDetailScreen(
                          // Data used by the detail screen
                          recipe: RecipeDetailData(
                            id: recipe.id,
                            name: recipe.name,
                            image: recipe.localImage ?? recipe.image,
                            ingredients: recipe.ingredients,
                            instructions: recipe.instructions,
                            category: recipe.cuisine,
                            isMyRecipe: true,
                            isLocalImage: recipe.localImage != null,
                            source: "myrecipe",
                          ),

                          // Pass the complete MyRecipeModel so EditRecipeScreen can use it.
                          myRecipe: recipe,
                        ),
                      ),
                    );
                  },

                  child: Card(
                    color: Colors.white,
                    elevation: 2,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: recipe.localImage != null
                              ? Image.file(
                                  File(recipe.localImage!),
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                )
                              : recipe.image.isNotEmpty
                              ? Image.network(
                                  recipe.image,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return _imagePlaceholder();
                                  },
                                )
                              : _imagePlaceholder(),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            recipe.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF32343E),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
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

  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF0F0F0),
      alignment: Alignment.center,
      child: const Icon(Icons.restaurant, size: 45, color: Color(0xFFFF7622)),
    );
  }
}
