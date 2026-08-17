import 'package:flutter/material.dart';

import 'package:khana_go/common/custom_text.dart';
import 'package:khana_go/common/custom_text_formfield.dart';
import 'package:khana_go/screens/main_login.dart';
import 'package:khana_go/screens/main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneNoController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool agreeToTerms = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneNoController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  void registerUser() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    //Terms and Conditions checkbox.
    if (!agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please agree to the Terms of Services and Privacy Policy",
          ),
        ),
      );

      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFFF5A1F),
        foregroundColor: Colors.white,
        elevation: 10,
        title: Row(
          children: [
            const Icon(Icons.computer_outlined),
            const SizedBox(width: 10),
            const CustomText(
              text: "Registration Page",
              color: Colors.white,
              fontSize: 18,
            ),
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
                    Center(
                      child: Container(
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
                    ),

                    const SizedBox(height: 10),

                    const Center(
                      child: CustomText(
                        text: "Join Foodie",
                        fontSize: 30,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Center(
                      child: Column(
                        children: const [
                          CustomText(
                            text: "Create an account to start your culinary",
                            fontSize: 14,
                            color: Colors.black,
                          ),

                          CustomText(
                            text: "journey",
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    CustomTextFormfield(
                      icon: Icons.person_outline_outlined,
                      hintText: "Arjun Gurung",
                      labelText: "Full Name",
                      controller: _usernameController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Full name cannot be empty";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),
                    CustomTextFormfield(
                      icon: Icons.mail_outline,
                      hintText: "arjun1@gmail.com",
                      labelText: "Email",
                      controller: _emailController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Email cannot be empty";
                        }

                        final email = value.trim();

                        // Basic proper email validation.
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
                      icon: Icons.phone_outlined,
                      hintText: "9812345678",
                      labelText: "Phone Number",
                      controller: _phoneNoController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Phone number cannot be empty";
                        }

                        final phone = value.trim();

                        // Checks for 10 digits in number
                        final phonePattern = RegExp(r'^\d{10}$');

                        if (!phonePattern.hasMatch(phone)) {
                          return "Phone number must be exactly 10 digits";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    CustomTextFormfield(
                      icon: Icons.lock_outlined,
                      hintText: "@arjun123",
                      labelText: "Password",
                      isPassword: true,
                      controller: _passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password cannot be empty";
                        }

                        if (value.length < 8) {
                          return "Password must be at least 8 characters";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    CustomTextFormfield(
                      icon: Icons.lock_clock_outlined,
                      hintText: "@arjun123",
                      labelText: "Confirm Password",
                      isPassword: true,
                      controller: _confirmPasswordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Confirm password cannot be empty";
                        }

                        if (value != _passwordController.text) {
                          return "Passwords do not match";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Checkbox(
                          value: agreeToTerms,
                          onChanged: (value) {
                            setState(() {
                              agreeToTerms = value ?? false;
                            });
                          },
                        ),

                        const Expanded(
                          child: Text(
                            "I agree to the Terms of Services and Privacy Policy.",
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: registerUser,
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: const Color(0xFFFF5A1F),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              "Create Account",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(width: 30),

                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CustomText(text: "Already have an account?"),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainLogin(),
                                ),
                              );
                            },

                            child: const CustomText(
                              text: "Log In",
                              color: Color(0xFFFF5A1F),
                            ),
                          ),
                        ],
                      ),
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
