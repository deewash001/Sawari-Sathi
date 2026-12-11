import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String selectedRole = 'Vehicle Owner';
  bool agreeTerms = false;
  bool hidePassword = true;

  void signUp() {
    String name = nameController.text;
    String email = emailController.text;
    String phone = phoneController.text;
    String password = passwordController.text;

    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
      showMessage('Please fill in all fields');
    } else if (!email.contains('@')) {
      showMessage('Please enter a valid email');
    } else if (phone.length != 10) {
      showMessage('Mobile number must be 10 digits');
    } else if (password.length < 8) {
      showMessage('Password must be at least 8 characters');
    } else if (!agreeTerms) {
      showMessage('Please agree to the Terms and Privacy Policy');
    } else {
      showMessage('Account created! Please sign in.');
      Navigator.pop(context); // go back to Login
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
                "Let's get you started",
                style: TextStyle(color: Color(0xFF278A43)),
              ),
              const SizedBox(height: 4),
              const Text(
                'A better road ahead.',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Create your free account. Bring a little order to the road.',
              ),
              const SizedBox(height: 20),

              _buildLabel('I am joining as*'),
              Row(
                children: [
                  _buildRoleChip('Vehicle Owner'),
                  const SizedBox(width: 12),
                  _buildRoleChip('Admin'),
                ],
              ),
              const SizedBox(height: 20),

              _buildLabel('Full name*'),
              _buildTextField(nameController, 'Enter your full name'),
              const SizedBox(height: 16),

              _buildLabel('Email address*'),
              _buildTextField(emailController, 'Enter your email'),
              const SizedBox(height: 16),

              _buildLabel('Mobile number*'),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: _inputStyle('Enter mobile number')
                    .copyWith(prefixText: '+977  |  ', counterText: ''),
              ),
              const SizedBox(height: 16),

              _buildLabel('Password*'),
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: _inputStyle('Create a strong password').copyWith(
                  helperText: 'At least 8 characters, including a number.',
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
                children: [
                  Checkbox(
                    value: agreeTerms,
                    activeColor: const Color(0xFF278A43),
                    onChanged: (value) {
                      setState(() {
                        agreeTerms = value!;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                      'I agree to the Terms of Service and Privacy Policy.',
                      style: TextStyle(fontSize: 12),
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
                onPressed: signUp,
                child: const Text(
                  'Create account',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account?'),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Sign in',
                      style: TextStyle(color: Color(0xFF278A43)),
                    ),
                  ),
                ],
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

  Widget _buildTextField(TextEditingController controller, String hint) {
    return TextField(controller: controller, decoration: _inputStyle(hint));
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
