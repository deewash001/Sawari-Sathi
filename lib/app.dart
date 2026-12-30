import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/pages/splash_page.dart';
import 'package:sawari_saathi/theme/app_theme.dart';

class SawariSathiApp extends StatelessWidget {
  const SawariSathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sawari Saathi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashPage(),
    );
  }
}
