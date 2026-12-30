import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/pages/login_page.dart';
import 'package:sawari_saathi/pages/onboarding_page_two.dart';
import 'package:sawari_saathi/theme/app_theme.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          child: Column(
            children: <Widget>[
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'Skip',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const Spacer(),
              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.black, width: 1.2),
                ),
                child: const Icon(
                  Icons.account_balance_wallet,
                  size: 100,
                  color: green,
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Track Every Expense',
                textAlign: TextAlign.center,
                style: headingStyle.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 14),
              const Text(
                'Record fuel, servicing and spare part costs of all your vehicles in NPR.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  _buildDot(true),
                  _buildDot(false),
                  _buildDot(false),
                ],
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          const OnboardingPageTwo(),
                    ),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text('Next'),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 10,
      width: isActive ? 28 : 10,
      decoration: BoxDecoration(
        color: isActive ? green : Colors.black26,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
