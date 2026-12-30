import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/pages/login_page.dart';
import 'package:sawari_saathi/theme/app_theme.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key, required this.role});

  final String role;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: <Widget>[
          const CircleAvatar(
            radius: 40,
            backgroundColor: green,
            child: Text(
              'D',
              style: TextStyle(color: Colors.white, fontSize: 28),
            ),
          ),
          const SizedBox(height: 12),
          Text('Diwash Rijal', style: headingStyle.copyWith(fontSize: 22)),
          const SizedBox(height: 6),
          Chip(label: Text(role)),
          const SizedBox(height: 20),
          _buildInfoTile(Icons.email_outlined, 'diwash@gmail.com'),
          _buildInfoTile(Icons.phone_android, '+977 9812345678'),
          _buildInfoTile(
            Icons.directions_car_outlined,
            '2 vehicles registered',
          ),
          _buildInfoTile(Icons.description_outlined, '4 documents stored'),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: ink,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const LoginPage(),
                  ),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: <Widget>[
          Icon(icon, color: green),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
