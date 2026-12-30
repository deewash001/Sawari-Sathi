import 'package:material_ui/material_ui.dart';

const Color green = Color(0xFF278A43);
const Color darkGreen = Color(0xFF1B5E2F);
const Color lightGreen = Color(0xFFB5EDAE);
const Color ink = Color(0xFF111111);
const Color pink = Color(0xFFE0B4B4);
const Color pinkBorder = Color(0xFFC77D7D);

const TextStyle headingStyle = TextStyle(
  fontFamily: 'Lora',
  fontWeight: FontWeight.bold,
  color: Colors.black,
);

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      fontFamily: 'Inter',
      colorScheme: ColorScheme.fromSeed(seedColor: green),
      scaffoldBackgroundColor: const Color(0xFFD9D9D9),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: green,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
            side: const BorderSide(color: darkGreen, width: 1.2),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: green),
      ),
    );
  }
}
