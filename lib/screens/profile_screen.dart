import 'package:flutter/material.dart';
import 'package:khana_go/screens/login_screen.dart';

import 'package:khana_go/widgets/profile_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF4EA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFFFF4EA),
        elevation: 0,
        title: const Text(
          "Khana Go",
          style: TextStyle(
            color: Color(0xFF9A3F13),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

     
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Center(
            child: Column(
              children: [  
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: const AssetImage(
                        "assets/images/profile.jpg",
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 2,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF7622),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  "Alex",
                  style: TextStyle(
                    color: Color(0xFF32343E),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                
                const Text(
                  "alex12@gmail.com",
                  style: TextStyle(color: Color(0xFF646982), fontSize: 13),
                ),
                const SizedBox(height: 25),
                
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Account",
                    style: TextStyle(
                      color: Color(0xFF32343E),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Account card
                Container(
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
                  child: Column(
                    children: [
                      // Personal Information
                      ProfileRow(
                        icon: Icons.person_outline,
                        title: "Personal Information",
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 55),
                      // Saved Recipes
                      ProfileRow(
                        icon: Icons.bookmark_border,
                        title: "Saved Recipes",
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
            
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Preferences",
                    style: TextStyle(
                      color: Color(0xFF32343E),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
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
                  child: Column(
                    children: [
                      ProfileRow(
                        icon: Icons.notifications_none,
                        title: "Notifications",
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 55),
                      ProfileRow(
                        icon: Icons.palette_outlined,
                        title: "Appearance",
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
               
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "About",
                    style: TextStyle(
                      color: Color(0xFF32343E),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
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
                  child: Column(
                    children: [
                      ProfileRow(
                        icon: Icons.info_outline,
                        title: "About Khana Go",
                        onTap: () {},
                      ),

                      const Divider(height: 1, indent: 55),

                      ProfileRow(
                        icon: Icons.privacy_tip_outlined,
                        title: "Privacy Policy",
                        onTap: () {},
                      ),

                      const Divider(height: 1, indent: 55),
                      ProfileRow(
                        icon: Icons.description_outlined,
                        title: "Terms of Service",
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 55),
                      ProfileRow(
                        icon: Icons.settings,
                        title: "Settings",
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()),);
                  },
                  style: ElevatedButton.styleFrom(minimumSize: Size(200, 55)),
                  child: Text("Log Out"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
