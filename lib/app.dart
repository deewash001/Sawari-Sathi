import 'package:flutter/material.dart';

import 'pages/splash_page.dart';

class SawariSathiApp extends StatelessWidget {
  const SawariSathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Sawari Saathi',
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}
