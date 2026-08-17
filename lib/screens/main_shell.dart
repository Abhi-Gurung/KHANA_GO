import 'package:flutter/material.dart';
import 'package:khana_go/screens/category_screen.dart';
import 'package:khana_go/screens/favourite_screen.dart';
import 'package:khana_go/screens/home_screen.dart';
import 'package:khana_go/screens/my_recipe_screen.dart';
import 'package:khana_go/screens/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  late final List<Widget> pages = [
    const HomeScreen(),
    const CategoryScreen(),
    const MyRecipeScreen(),
    const FavouriteScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),


          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            label: "Categories",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            label: "My Recipes",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: "Favourites",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
