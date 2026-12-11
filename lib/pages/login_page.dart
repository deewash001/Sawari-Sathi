import 'package:flutter/material.dart';

import 'signup_page.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String selectedRole = 'Vehicle Owner';
  bool rememberMe = false;
  bool hidePassword = true;

  void login() {
    String email = emailController.text;
    String password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showMessage('Please fill in all fields');
    } else if (!email.contains('@')) {
      showMessage('Please enter a valid email');
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardPage(role: selectedRole),
        ),
      );
    }
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9D9D9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Good to see you again',
                style: TextStyle(color: Color(0xFF278A43)),
              ),
              const SizedBox(height: 4),
              const Text(
                'Welcome back',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Sign in and pick up where your journey left off'),
              const SizedBox(height: 24),

              // Role selection
              _buildLabel('Select your role*'),
              Row(
                children: [
                  _buildRoleChip('Vehicle Owner'),
                  const SizedBox(width: 12),
                  _buildRoleChip('Admin'),
                ],
              ),
              const SizedBox(height: 20),

              _buildLabel('Email address*'),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputStyle('helloworld@gmail.com'),
              ),
              const SizedBox(height: 16),

              _buildLabel('Password*'),
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: _inputStyle('Enter your password').copyWith(
                  suffixIcon: TextButton(
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                    child: Text(
                      hidePassword ? 'Show' : 'Hide',
                      style: const TextStyle(color: Color(0xFF278A43)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        activeColor: const Color(0xFF278A43),
                        onChanged: (value) {
                          setState(() {
                            rememberMe = value!;
                          });
                        },
                      ),
                      const Text('Remember me'),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      showMessage('Please contact support.');
                    },
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(color: Color(0xFF278A43)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF278A43),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: login,
                child: const Text(
                  'Sign in to your account',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Create account',
                      style: TextStyle(color: Color(0xFF278A43)),
                    ),
                  ),
                ],
              ),
              const Center(
                child: Text(
                  'By signing in, you agree to our Terms & Privacy Policy',
                  style: TextStyle(fontSize: 11),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Need a hand? Contact support',
                  style: TextStyle(fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  // Role chip (selected one is pink like the Figma design)
  Widget _buildRoleChip(String role) {
    bool isSelected = selectedRole == role;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE0B4B4) : Colors.white,
          border: isSelected
              ? Border.all(color: const Color(0xFFC77D7D), width: 1.5)
              : null,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(role, style: const TextStyle(fontSize: 12)),
      ),
    );
  }

  InputDecoration _inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFE9E9E9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Colors.black),
      ),
    );
  }
}
