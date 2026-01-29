import 'package:flutter/material.dart';

// Screens
import 'screens/welcome.dart';
import 'screens/onboarding.dart';
import 'screens/home.dart';
import 'screens/order/order_received.dart';

// App theme
import 'theme/app_theme.dart';

void main() {

  // App entry point
  runApp(const MyApp()); 
  
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Global app theme
      theme: AppTheme.theme,

      // First screen when app starts
      initialRoute: '/welcome',

      // App navigation routes
      routes: {
        '/welcome': (_) => const WelcomeScreen(),
        '/onboarding': (_) => OnboardingScreen(),
        '/home': (_) => const HomeScreen(),
        '/order_received': (_) => const OrderReceivedScreen(),
      },
    );
  }
}
