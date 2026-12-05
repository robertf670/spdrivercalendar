import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spdrivercalendar/theme/app_bar_color.dart';

class AppTheme {
  // Main color palette
  static const Color primaryColor = Color(0xFF1E88E5); // Blue
  static const Color secondaryColor = Color(0xFF26A69A); // Teal
  static const Color errorColor = Color(0xFFD32F2F); // Red
  static const Color warningColor = Color(0xFFFFA000); // Amber
  static const Color successColor = Color(0xFF388E3C); // Green

  // Shift type colors with better contrast
  static const Map<String, Color> shiftColors = {
    'E': Color(0xFF66BB6A), // Early - Green
    'L': Color(0xFFFF9800), // Late - Orange
    'M': Color(0xFF9575CD), // Middle - Purple
    'R': Color(0xFF42A5F5), // Rest - Blue
    // 'BC': Color(0xFF4DB6AC), // Bus Check - Teal <-- Commented out as BC shifts use standard roster colors
  };

  // Add holiday color constant
  static const Color holidayColor = Color(0xFF00BCD4); // Teal color for holidays

  // Border radius
  static const double borderRadius = 12.0;
  
  static Color _appBarBorder(Color background) {
    if (background.computeLuminance() < 0.12) {
      return Color.lerp(background, Colors.white, 0.22)!;
    }
    return Color.lerp(background, Colors.black, 0.22)!;
  }

  static AppBarTheme appBarTheme(Color background, {required bool dark}) {
    final foreground = AppBarColorChoice.foregroundFor(background);
    final lightIcons = foreground == Colors.white;
    return AppBarTheme(
      backgroundColor: background,
      foregroundColor: foreground,
      titleTextStyle: TextStyle(
        color: foreground,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      shape: Border(
        bottom: BorderSide(color: _appBarBorder(background)),
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: lightIcons ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: dark ? const Color(0xFF121212) : Colors.white,
        systemNavigationBarIconBrightness:
            dark ? Brightness.light : Brightness.dark,
      ),
    );
  }

  // Create light theme
  static ThemeData lightTheme({Color? appBarColor}) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        error: errorColor,
      ),
      appBarTheme: appBarTheme(
        appBarColor ?? AppBarColorChoice.lightDefault,
        dark: false,
      ),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
  
  // Create dark theme
  static ThemeData darkTheme({Color? appBarColor}) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        error: errorColor,
        surface: Color(0xFF121212),
        surfaceContainerLow: Color(0xFF1A1A1A),
        surfaceContainer: Color(0xFF1E1E1E),
        surfaceContainerHigh: Color(0xFF232323),
        surfaceContainerHighest: Color(0xFF2A2A2A),
        onSurface: Colors.white,
        onSurfaceVariant: Color(0xFFB0B0B0),
        outline: Color(0xFF555555),
        outlineVariant: Color(0xFF333333),
      ),
      appBarTheme: appBarTheme(
        appBarColor ?? AppBarColorChoice.darkDefault,
        dark: true,
      ),
      cardTheme: CardThemeData(
        // Ensure card color provides contrast with background in dark mode
        color: const Color(0xFF1E1E1E), // Better dark card color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      // Add DropdownMenuTheme for dark mode styling
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: const TextStyle(color: Colors.white), // Ensure dropdown text is white
        inputDecorationTheme: const InputDecorationTheme( // Style the dropdown button appearance if needed
          labelStyle: TextStyle(color: Colors.white70), // Style label if applicable
          hintStyle: TextStyle(color: Colors.white70), // Style hint text if applicable
        ),
        menuStyle: MenuStyle(
          backgroundColor: WidgetStateProperty.all(const Color(0xFF2A2A2A)), // Better dark menu background
          surfaceTintColor: WidgetStateProperty.all(const Color(0xFF2A2A2A)), // Optional: blend color
          shape: WidgetStateProperty.all(RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(borderRadius / 2),
          )),
        ),
      ),
      // Add snackbar theme for dark mode
      snackBarTheme: SnackBarThemeData(
        backgroundColor: const Color(0xFF2A2A2A),
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius / 2),
        ),
      ),
      // Add dialog theme for dark mode
      dialogTheme: DialogThemeData(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      // Add input decoration theme for dark mode
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF2A2A2A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius / 2),
          borderSide: const BorderSide(color: Color(0xFF555555)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius / 2),
          borderSide: const BorderSide(color: Color(0xFF555555)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius / 2),
          borderSide: const BorderSide(color: primaryColor),
        ),
        labelStyle: const TextStyle(color: Colors.white70),
        hintStyle: const TextStyle(color: Colors.white54),
      ),
    );
  }
}
