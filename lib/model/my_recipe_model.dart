class MyRecipeModel {
  final int id;
  final String name;
  final List<String> ingredients;
  final List<String> instructions;
  final String image;
  final String cuisine;
  final String? localImage;

  MyRecipeModel({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    required this.image,
    required this.cuisine,
    this.localImage,
  });

  factory MyRecipeModel.fromJson(Map<String, dynamic> json) {
    return MyRecipeModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      ingredients: List<String>.from(json["ingredients"] ?? []),
      instructions: List<String>.from(json["instructions"] ?? []),
      image: json["image"] ?? "",
      cuisine: json["cuisine"] ?? "",
    );
  }
}
