class FavouriteRecipeModel {
  final int id;
  final String name;
  final String image;
  final String category;

  // To identify the source api from which the recipe is reveived
  final String source;

  // True if the image is stored locally on the device.
  final bool isLocalImage;

  FavouriteRecipeModel({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.source,
    required this.isLocalImage,
  });
}
