import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/pages/login_page.dart';
import 'package:sawari_saathi/theme/app_theme.dart';
import 'package:sawari_saathi/widgets/app_inputs.dart';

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
  bool hidePassword = true;
  bool agreeTerms = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void signUp() {
    final String name = nameController.text.trim();
    final String email = emailController.text.trim();
    final String phone = phoneController.text.trim();
    final String password = passwordController.text;

    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
      showMessage('Please fill in all fields');
    } else if (!email.contains('@') || !email.contains('.')) {
      showMessage('Please enter a valid email (example: abc@gmail.com)');
    } else if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
      showMessage('Mobile number must be 10 digits');
    } else if (password.length < 8) {
      showMessage('Password must be at least 8 characters');
    } else if (!password.contains(RegExp('[0-9]'))) {
      showMessage('Password must include a number');
    } else if (!agreeTerms) {
      showMessage('Please agree to the Terms and Privacy Policy');
    } else {
      showMessage('Account created! Please sign in.');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const LoginPage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 16),
              const PageHeader(
                smallText: "Let's get you started",
                title: 'A better road ahead.',
                subtitle: 'Create your free account. Bring a little order to the road.',
              ),
              const SizedBox(height: 8),
              const AppLabel('I am joining as*'),
              RoleSelector(
                selectedRole: selectedRole,
                onChanged: (String role) {
                  setState(() {
                    selectedRole = role;
                  });
                },
              ),
              const AppLabel('Full name*'),
              AppTextField(
                controller: nameController,
                hint: 'Enter your full name',
              ),
              const AppLabel('Email address*'),
              AppTextField(
                controller: emailController,
                hint: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
              ),
              const AppLabel('Mobile number*'),
              AppTextField(
                controller: phoneController,
                hint: 'Enter mobile number',
                keyboardType: TextInputType.phone,
                maxLength: 10,
                prefixText: '+977  |  ',
              ),
              const AppLabel('Password*'),
              AppTextField(
                controller: passwordController,
                hint: 'Create a strong password',
                obscure: hidePassword,
                suffix: TextButton(
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                  child: Text(
                    hidePassword ? 'Show' : 'Hide',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  'At least 8 characters, including a number.',
                  style: TextStyle(fontSize: 11),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  Checkbox(
                    value: agreeTerms,
                    activeColor: green,
                    onChanged: (bool? value) {
                      setState(() {
                        agreeTerms = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          color: Colors.black,
                        ),
                        children: <TextSpan>[
                          TextSpan(text: 'I agree to the '),
                          TextSpan(
                            text: 'Terms of Service',
                            style: TextStyle(
                              color: green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              color: green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: '.'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: signUp,
                child: const Text('Create account  →'),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text('Already have an account?'),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Sign in',
                      style: TextStyle(fontWeight: FontWeight.bold),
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
}
