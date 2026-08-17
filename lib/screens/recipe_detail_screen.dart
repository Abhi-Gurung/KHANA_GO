import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/model/favourite_recipe_model.dart';
import 'package:khana_go/model/my_recipe_model.dart';
import 'package:khana_go/model/recipe_detail_data.dart';

import 'package:khana_go/provider/favourite_provider.dart';
import 'package:khana_go/provider/my_recipe_provider.dart';

import 'package:khana_go/screens/edit_recipe_screen.dart';

class RecipeDetailScreen extends StatefulWidget {
  final RecipeDetailData recipe;

  // Only used for our own recipes.
  final MyRecipeModel? myRecipe;

  const RecipeDetailScreen({super.key, required this.recipe, this.myRecipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  late RecipeDetailData currentRecipe;

  @override
  void initState() {
    super.initState();
    currentRecipe = widget.recipe;
  }

  Future<void> editRecipe() async {
    // This only works for our own recipes.
    if (widget.myRecipe == null) {
      return;
    }

    final updatedRecipe = await Navigator.push<MyRecipeModel>(
      context,
      MaterialPageRoute(
        builder: (context) => EditRecipeScreen(recipe: widget.myRecipe!),
      ),
    );

    // If the user saved changes.

    if (updatedRecipe != null) {
      setState(() {
        currentRecipe = RecipeDetailData(
          id: updatedRecipe.id,
          name: updatedRecipe.name,
          image: updatedRecipe.localImage ?? updatedRecipe.image,
          ingredients: updatedRecipe.ingredients,
          instructions: updatedRecipe.instructions,
          category: updatedRecipe.cuisine,
          isMyRecipe: true,
          isLocalImage: updatedRecipe.localImage != null,
          source: "myRecipe",
        );
      });
    }
  }

  Future<void> deleteRecipe() async {
    if (widget.myRecipe == null) {
      return;
    }
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Recipe?"),
          content: const Text("Are you sure you want to delete this recipe?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true) {
      return;
    }

    final success = await context.read<MyRecipeProvider>().deleteRecipe(
      widget.myRecipe!.id,
    );

    if (!mounted) {
      return;
    }
    if (success) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Failed to delete recipe")));
    }
  }

  Widget favouriteButton() {
    return Consumer<FavouriteProvider>(
      builder: (context, favouriteProvider, child) {
        // Check whether this recipe is already favourtite
        final isFavourite = favouriteProvider.isFavourite(
          id: currentRecipe.id,
          source: currentRecipe.source,
        );

        final favouriteRecipe = FavouriteRecipeModel(
          id: currentRecipe.id,
          name: currentRecipe.name,
          image: currentRecipe.image,
          category: currentRecipe.category,
          source: currentRecipe.source,
          isLocalImage: currentRecipe.isLocalImage,
        );

        return SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton.icon(
            // Add or remove favourite.
            onPressed: () {
              favouriteProvider.toggleFavourite(favouriteRecipe);
            },

            // Change icon depending on current favourite state
            icon: Icon(isFavourite ? Icons.favorite : Icons.favorite_border),
            label: Text(
              isFavourite ? "Remove from Favourites" : "Add to Favourites",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF7622),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFDFC),
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back, color: Color(0xFF32343E)),
        ),
        title: const Text(
          "Recipe Details",
          style: TextStyle(
            color: Color(0xFF32343E),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: currentRecipe.isLocalImage
                    ? Image.file(
                        File(currentRecipe.image),
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        currentRecipe.image,
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return _imagePlaceholder();
                        },
                      ),
              ),
              const SizedBox(height: 20),
              Text(
                currentRecipe.name,
                style: const TextStyle(
                  color: Color(0xFF32343E),
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                currentRecipe.category,
                style: const TextStyle(color: Color(0xFF646982), fontSize: 14),
              ),
              if (currentRecipe.isMyRecipe) ...[
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: editRecipe,
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text("Edit"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFFF7622),
                          side: const BorderSide(color: Color(0xFFFF7622)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: deleteRecipe,
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: const Text("Delete"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 25),

              const Text(
                "Ingredients",
                style: TextStyle(
                  color: Color(0xFF32343E),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Column(
                children: currentRecipe.ingredients.map((ingredient) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.circle,
                          size: 8,
                          color: Color(0xFFFF7622),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            ingredient,
                            style: const TextStyle(
                              color: Color(0xFF32343E),
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              const Text(
                "Instructions",
                style: TextStyle(
                  color: Color(0xFF32343E),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Column(
                children: currentRecipe.instructions.asMap().entries.map((
                  entry,
                ) {
                  final index = entry.key;
                  final instruction = entry.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // NUMBER
                        Container(
                          width: 32,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF7622),
                            shape: BoxShape.circle,
                          ),

                          child: Text(
                            "${index + 1}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // INSTRUCTION
                        Expanded(
                          child: Text(
                            instruction,
                            style: const TextStyle(
                              color: Color(0xFF32343E),
                              fontSize: 15,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 25),
              favouriteButton(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: const Icon(Icons.restaurant, size: 50, color: Color(0xFFFF7622)),
    );
  }
}
