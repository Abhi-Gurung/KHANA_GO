import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/model/my_recipe_model.dart';
import 'package:khana_go/provider/my_recipe_provider.dart';

class EditRecipeScreen extends StatefulWidget {
  final MyRecipeModel recipe;

  const EditRecipeScreen({super.key, required this.recipe});

  @override
  State<EditRecipeScreen> createState() => _EditRecipeScreenState();
}

class _EditRecipeScreenState extends State<EditRecipeScreen> {
  final ImagePicker _picker = ImagePicker();

  XFile? selectedImage;

  late TextEditingController nameController;
  late TextEditingController ingredientsController;
  late TextEditingController instructionsController;

  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    // Fill fields with existing recipe data.
    nameController = TextEditingController(text: widget.recipe.name);
    ingredientsController = TextEditingController(
      text: widget.recipe.ingredients.join("\n"),
    );

    instructionsController = TextEditingController(
      text: widget.recipe.instructions.join("\n"),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    ingredientsController.dispose();
    instructionsController.dispose();

    super.dispose();
  }

  Future<void> pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = image;
      });
    }
  }

  Future<void> saveChanges() async {
    final name = nameController.text.trim();

    if (name.isEmpty) {
      return;
    }

    final ingredients = ingredientsController.text
        .split("\n")
        .where((item) => item.trim().isNotEmpty)
        .toList();

    final instructions = instructionsController.text
        .split("\n")
        .where((item) => item.trim().isNotEmpty)
        .toList();

    // Use new image if selected.
    // Otherwise keep existing local image.
    final localImage = selectedImage?.path ?? widget.recipe.localImage;

    setState(() {
      isSaving = true;
    });

    // PUT request through Provider.
    final updatedRecipe = await context.read<MyRecipeProvider>().updateRecipe(
      id: widget.recipe.id,
      name: name,
      ingredients: ingredients,
      instructions: instructions,
      localImage: localImage,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      isSaving = false;
    });

    // Return updated recipe to Detail Screen.
    if (updatedRecipe != null) {
      Navigator.pop(context, updatedRecipe);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFDFC),
        elevation: 0,
        title: const Text(
          "Edit Recipe",
          style: TextStyle(
            color: Color(0xFF32343E),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: pickImage,
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(18),
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: selectedImage != null
                      ? Image.file(File(selectedImage!.path), fit: BoxFit.cover)
                      : widget.recipe.localImage != null
                      ? Image.file(
                          File(widget.recipe.localImage!),
                          fit: BoxFit.cover,
                        )
                      : widget.recipe.image.isNotEmpty
                      ? Image.network(
                          widget.recipe.image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _imagePlaceholder();
                          },
                        )
                      : _imagePlaceholder(),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Recipe Name",
              style: TextStyle(
                color: Color(0xFF32343E),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Recipe name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Ingredients",
              style: TextStyle(
                color: Color(0xFF32343E),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: ingredientsController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Enter each ingredient on a new line",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Instructions",
              style: TextStyle(
                color: Color(0xFF32343E),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: instructionsController,
              maxLines: 7,
              decoration: InputDecoration(
                hintText: "Enter each step on a new line",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isSaving ? null : saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7622),
                  disabledBackgroundColor: const Color(0xFFFFB38A),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                child: isSaving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        "Save Changes",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: const Color(0xFFF0F0F0),
      alignment: Alignment.center,
      child: const Icon(Icons.restaurant, size: 50, color: Color(0xFFFF7622)),
    );
  }
}
