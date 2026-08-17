import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/provider/meal_provider.dart';
import 'package:khana_go/model/meal_model.dart';
import 'package:khana_go/screens/recipe_detail_screen.dart';

import 'package:khana_go/common/custom_text.dart';
import 'package:khana_go/widgets/category_card.dart';
import 'package:khana_go/widgets/meal_of_the_day.dart';
import 'package:khana_go/widgets/featured_recipe_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> openMealDetails(MealModel meal) async {
    final provider = context.read<MealProvider>();

    // Get the complete recipe using the meal ID.
    final details = await provider.getMealDetails(meal.id);

    if (!mounted) {
      return;
    }

    // If API request failed.
    if (details == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to load recipe details")),
      );

      return;
    }

    // Open the existing detail screen.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetailScreen(recipe: details),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MealProvider>().getRandomMeal();
      context.read<MealProvider>().getFeaturedMeals();
    });
  }

  @override
  Widget build(BuildContext context) {
    final mealProvider = context.watch<MealProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF4EA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFFFF4EA),
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: Color.fromARGB(255, 173, 69, 5),
                    ),
                    CustomText(
                      text: "Pokhara, Nepal",
                      color: const Color(0xFF584237),
                    ),
                  ],
                ),

                CustomText(
                  text: "Good afternoon, Alex",
                  color: const Color.fromARGB(255, 137, 80, 52),
                  fontSize: 20,
                ),
              ],
            ),

            const Spacer(),

            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFF5EDE8),
                  ),
                ),

                const Icon(
                  Icons.notifications_none_outlined,
                  size: 35,
                  color: Color.fromARGB(255, 173, 69, 5),
                ),
              ],
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                height: 55,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search Recipes, meals...",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Categories",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(onPressed: () {}, child: const Text("See all")),
                ],
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    const CategoryCard(
                      image: "assets/images/chicken.jpg",
                      name: "Chicken",
                    ),

                    const CategoryCard(
                      image: "assets/images/NewariFood.jpg",
                      name: "Newari Khaja Set",
                    ),

                    const CategoryCard(
                      image: "assets/images/IndianCuisine.jpg",
                      name: "Indian Cuisine",
                    ),

                    const CategoryCard(
                      image: "assets/images/buff.jpg",
                      name: "Buff Items",
                    ),

                    const CategoryCard(
                      image: "assets/images/fastFood.jpg",
                      name: "Fast Foods",
                    ),

                    const CategoryCard(
                      image: "assets/images/koreanFood.jpg",
                      name: "Korean Cuisine",
                    ),

                    const CategoryCard(
                      image: "assets/images/IndianCuisine.jpg",
                      name: "Indian Cuisine",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Meal of the Day",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      context.read<MealProvider>().getRandomMeal();
                    },
                    child: const Text(
                      "Refresh",
                      style: TextStyle(
                        color: Color(0xFFFF7622),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              if (mealProvider.isLoading)
                const Center(child: CircularProgressIndicator())
              else if (mealProvider.randomMeal != null)
                GestureDetector(
                  onTap: () {
                    openMealDetails(mealProvider.randomMeal!);
                  },

                  child: MealOfTheDay(
                    image: mealProvider.randomMeal!.image,
                    mealName: mealProvider.randomMeal!.name,
                    category: mealProvider.randomMeal!.category,
                  ),
                )
              else
                const Center(child: Text("Failed to load meal")),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Featured Recipes",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 12),

              const FeaturedRecipeSlider(),
            ],
          ),
        ),
      ),
    );
  }
}
