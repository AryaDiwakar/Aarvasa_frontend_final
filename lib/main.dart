import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/login_screen.dart';
import 'screens/permission_screen.dart';
import 'screens/buy_rent_screen.dart';
import 'screens/property_type_screen.dart';
import 'screens/location_screen.dart';
import 'screens/main_navigation_wrapper.dart';
import 'screens/ai_landing_page.dart';
import 'screens/ai_chat_page.dart';
import 'screens/content_filtering_page.dart';
import 'screens/property_search_screen.dart';
import 'screens/price_trends_page2.dart';
import 'screens/price_trends_page3.dart';
import 'screens/price_trends_page4.dart';

/// ✅ ThemeProvider to manage dark/light theme globally
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const AarvasaApp(),
    ),
  );
}

class AarvasaApp extends StatelessWidget {
  const AarvasaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    // ✅ App Colors
    const primaryMaroon = Color(0xFF7B1E3D);
    const accentPink = Color(0xFFE91E63);
    const darkYellow = Color(0xFFFBC02D);

    return MaterialApp(
      title: 'Aarvasa',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,

      // 🌞 Light Theme
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: primaryMaroon,
        colorScheme: ColorScheme.light(
          primary: primaryMaroon,
          secondary: accentPink,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryMaroon,
          foregroundColor: Colors.white,
        ),
      ),

      // 🌙 Dark Theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: darkYellow,
        colorScheme: ColorScheme.dark(
          primary: darkYellow,
          secondary: darkYellow,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: darkYellow,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: darkYellow,
          foregroundColor: Colors.black,
        ),
      ),

      // Initial Screen
      home: const LoginScreen(),

      // Routes
      routes: {
        '/buyRent': (context) => const BuyRentScreen(),
        '/propertyType': (context) => const PropertyTypeScreen(),
        '/location': (context) => const LocationScreen(),
        '/permission': (context) => const PermissionScreen(),
        '/main': (context) => const MainNavigationWrapper(),
        '/ai-landing': (context) => const AILandingPage(),
        '/ai-chat': (context) => const AIChatPage(),
        '/content-filter': (context) => const ContentFilteringPage(),
        '/property-search': (context) => const PropertySearchScreen(),
        '/price-trends-2': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;
          return PriceTrendsPage2(selectedType: args['selectedType']);
        },
        '/price-trends-3': (context) => const PriceTrendsPage3(),
        '/price-trends-4': (context) => const PriceTrendsPage4(),
      },
    );
  }
}
