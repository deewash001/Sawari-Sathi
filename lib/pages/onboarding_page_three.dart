import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/pages/login_page.dart';
import 'package:sawari_saathi/theme/app_theme.dart';

class OnboardingPageThree extends StatelessWidget {
  const OnboardingPageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 48),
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
                  Icons.notifications_active,
                  size: 100,
                  color: green,
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Never Miss an Expiry',
                textAlign: TextAlign.center,
                style: headingStyle.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 14),
              const Text(
                'Get reminders before your documents expire and avoid late fines.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  _buildDot(false),
                  _buildDot(false),
                  _buildDot(true),
                ],
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => const LoginPage(),
                    ),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text('Get Started'),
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
