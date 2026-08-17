class RecipeDetailData {
  final int id;
  final String name;
  final String image;
  final List<String> ingredients;
  final List<String> instructions;
  final String category;
  final bool isMyRecipe;
  final bool isLocalImage;
  final String source;

  RecipeDetailData({
    required this.id,
    required this.name,
    required this.image,
    required this.ingredients,
    required this.instructions,
    required this.category,
    required this.isMyRecipe,
    required this.isLocalImage,
    required this.source,
  });
}
