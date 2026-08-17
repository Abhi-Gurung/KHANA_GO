import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:khana_go/common/custom_text.dart';
import 'package:khana_go/common/custom_text_formfield.dart';
import 'package:khana_go/provider/auth_provider.dart';
import 'package:khana_go/screens/main_shell.dart';
import 'package:khana_go/screens/login_screen.dart';

class MainLogin extends StatefulWidget {
  const MainLogin({super.key});

  @override
  State<MainLogin> createState() => _MainLoginState();
}

class _MainLoginState extends State<MainLogin> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController(text: 'john@mail.com');

  final _passwordController = TextEditingController(text: 'changeme');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  Future<void> loginUser() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final authProvider = context.read<AuthProvider>();

    final success = await authProvider.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    // Make sure this screen still exists.
    if (!mounted) {
      return;
    }

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainShell()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authProvider.errorMessage ?? "Invalid email or password",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFC),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFFF5A1F),
        foregroundColor: Colors.white,
        elevation: 10,
        title: Row(
          children: [
            const Icon(Icons.restaurant),
            const SizedBox(width: 10),
            const CustomText(text: "Login", color: Colors.white, fontSize: 18),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFDFC),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFF5A1F),
                      ),

                      child: const Icon(
                        Icons.restaurant,
                        color: Colors.white,
                        size: 38,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const CustomText(
                      text: "Welcome Back",
                      fontSize: 30,
                      color: Colors.black,
                    ),

                    const SizedBox(height: 8),

                    const CustomText(
                      text: "Login to continue your culinary journey",
                      fontSize: 14,
                      color: Colors.black,
                    ),

                    const SizedBox(height: 25),

                    CustomTextFormfield(
                      icon: Icons.mail_outline,
                      hintText: "example@gmail.com",
                      labelText: "Email",
                      controller: _emailController,
                      validator: (value) {
                        // Email cannot be empty.
                        if (value == null || value.trim().isEmpty) {
                          return "Email cannot be empty";
                        }

                        final email = value.trim();

                        final emailPattern = RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        );

                        if (!emailPattern.hasMatch(email)) {
                          return "Enter a valid email";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    CustomTextFormfield(
                      icon: Icons.lock_outline,
                      hintText: "Password",
                      labelText: "Password",
                      isPassword: true,
                      controller: _passwordController,
                      validator: (value) {
                        // Password cannot be empty.
                        if (value == null || value.isEmpty) {
                          return "Password cannot be empty";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : loginUser,
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: const Color(0xFFFF5A1F),
                          disabledBackgroundColor: const Color(0xFFFFB38A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Text(
                                    "Login",
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(width: 25),

                                  Icon(Icons.arrow_forward),
                                ],
                              ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(text: "Don't have an account?"),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },

                          child: const CustomText(
                            text: "Register",
                            color: Color(0xFFFF5A1F),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
