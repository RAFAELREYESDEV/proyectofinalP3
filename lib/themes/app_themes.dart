import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppThemes {
  static const Color primary = Color(0xFFD4AF37);
  static const Color secondary = Color(0xFFFFB703);
  static const Color darkBackground = Color(0xFF0B0F19);
  static const Color cardSurface = Color(0xFF141A26);
  static const Color textPrimary = Color(0xFFF5F5F7);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color borderGold = Color(0x3AD4AF37);

  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: darkBackground,
    appBarTheme: const AppBarThemeData(
      backgroundColor: darkBackground,
      foregroundColor: textPrimary,
      centerTitle: false,
      elevation: 0,
      iconTheme: IconThemeData(color: primary),
    ),
    textTheme: GoogleFonts.outfitTextTheme(
      ThemeData.dark().textTheme,
    ).apply(
      bodyColor: textPrimary,
      displayColor: textPrimary,
    ),
  );
}
