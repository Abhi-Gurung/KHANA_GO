import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/model/favourite_recipe_model.dart';
import 'package:khana_go/provider/favourite_provider.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavouriteProvider>();

    final favourites = provider.favourites;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF4EA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFFFF4EA),
        elevation: 0,
        title: const Text(
          "Favourites",
          style: TextStyle(
            color: Color(0xFF9A3F13),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: favourites.isEmpty
          ? _emptyState()
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              itemCount: favourites.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final recipe = favourites[index];
                return _FavouriteItem(recipe: recipe);
              },
            ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 70,
            color: const Color(0xFFFF7622).withValues(alpha: 0.5),
          ),

          const SizedBox(height: 15),

          const Text(
            "No favourites yet",
            style: TextStyle(
              color: Color(0xFF32343E),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "Save recipes you want to try later.",
            style: TextStyle(color: Color(0xFF646982), fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _FavouriteItem extends StatelessWidget {
  final FavouriteRecipeModel recipe;

  const _FavouriteItem({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(16),
            ),

            child: SizedBox(
              width: 105,
              height: 100,
              child: recipe.isLocalImage
                  ? Image.file(File(recipe.image), fit: BoxFit.cover)
                  : Image.network(
                      recipe.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _imagePlaceholder();
                      },
                    ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF32343E),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    recipe.category.isEmpty
                        ? _sourceName(recipe.source)
                        : recipe.category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF646982),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              context.read<FavouriteProvider>().removeFavourite(
                id: recipe.id,
                source: recipe.source,
              );
            },

            icon: const Icon(Icons.favorite, color: Color(0xFFFF7622)),
          ),

          const SizedBox(width: 5),
        ],
      ),
    );
  }

  static String _sourceName(String source) {
    switch (source) {
      case "mealdb":
        return "TheMealDB";
      case "dummyjson":
        return "DummyJSON";
      case "myRecipe":
        return "My Recipe";
      default:
        return "Recipe";
    }
  }

  static Widget _imagePlaceholder() {
    return Container(
      color: const Color(0xFFF0F0F0),
      alignment: Alignment.center,
      child: const Icon(Icons.restaurant, size: 35, color: Color(0xFFFF7622)),
    );
  }
}
