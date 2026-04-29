import 'package:flutter/material.dart';
import 'package:health_fit/constants.dart';

import '../../ui_components/styles.dart';
import '../../ui_components/widget_helper.dart';
import '../core/main_navigation.dart';
import 'login_view.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  SignUpPageState createState() => SignUpPageState();
}

class SignUpPageState extends State<SignUpPage> {
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  /// Helper method to build an oval-shaped TextField with border + shadow
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // "Sign Up" text at center, bold, black
              const SizedBox(height: 10),
              const Text(
                "Sign Up",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Username
              buildOvalTextField(
                controller: usernameController,
                labelText: "Username",
                iconData: Icons.person,
              ),
              // Email
              buildOvalTextField(
                controller: emailController,
                labelText: "Email",
                iconData: Icons.email,
              ),
              // Password
              buildOvalTextField(
                controller: passwordController,
                labelText: "Password",
                iconData: Icons.lock,
                obscureText: !_isPasswordVisible,
                toggleVisibility: () {
                  setState(() => _isPasswordVisible = !_isPasswordVisible);
                },
              ),
              // Confirm Password
              buildOvalTextField(
                controller: confirmPasswordController,
                labelText: "Confirm Password",
                iconData: Icons.lock,
                obscureText: !_isConfirmPasswordVisible,
                toggleVisibility: () {
                  setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible);
                },
              ),
              const SizedBox(height: 16),

              // Sign Up Button
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainNavigation()),
                  );
                },
                style: mainButtonStyle,
                child: const Text(
                  "Sign Up",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),

              // OR Divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey[400], thickness: 1)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text("OR", style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  ),
                  Expanded(child: Divider(color: Colors.grey[400], thickness: 1)),
                ],
              ),
              const SizedBox(height: 16),

              // Sign Up with Google
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('This feature shall be implemented.'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },

                  icon: const Icon(Icons.login, color: Colors.white, size: 16),
                  label: const Text(
                    "Sign Up with Google",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  style: altButtonStyle.copyWith(
                    backgroundColor: WidgetStateProperty.all(purpleColor),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),

              // Already have an account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginPage()),
                      );
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: purpleColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
