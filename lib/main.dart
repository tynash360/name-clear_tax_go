import 'package:clear_tax_go/screen/auth/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clear_tax_go/providers/theme_provider.dart';

// App screens
import 'package:clear_tax_go/screen/auth/onboarding_screen.dart';
import 'package:clear_tax_go/screen/auth/login_screen.dart';
import 'package:clear_tax_go/screen/auth/dashboard_screen.dart';
import 'package:clear_tax_go/screen/ride_screen.dart';
import 'package:clear_tax_go/screen/courier_screen.dart';
import 'package:clear_tax_go/screen/intercity_screen.dart';
import 'package:clear_tax_go/screen/promotions_screen.dart';
import 'package:clear_tax_go/screen/trip_history_screen.dart';
import 'package:clear_tax_go/screen/notifications_screen.dart';
import 'package:clear_tax_go/screen/wallet_screen.dart';
import 'package:clear_tax_go/screen/settings_screen.dart';
import 'package:clear_tax_go/screen/help_center_screen.dart';
import 'package:clear_tax_go/screen/support_screen.dart';
import 'package:clear_tax_go/screen/safety_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeProvider = ThemeProvider();
  await themeProvider.loadFromPrefs();
  runApp(ChangeNotifierProvider.value(
    value: themeProvider,
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Clear Tax and Go',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFFFFC107),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFC107)),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFFFC107), brightness: Brightness.dark),
        useMaterial3: true,
      ),
      themeMode: themeProvider.themeMode,

      // First screen user sees
      initialRoute: '/onboarding',

      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const SignInScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/ride': (context) => const RideScreen(),
        '/courier': (context) => const CourierScreen(),
        '/intercity': (context) => const IntercityScreen(),
        '/promotions': (context) => const PromotionsScreen(),
        '/trip_history': (context) => const TripHistoryScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/wallet': (context) => const WalletScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/help_center': (context) => const HelpCenterScreen(),
        '/support': (context) => const SupportScreen(),
        '/safety': (context) => const SafetyScreen(),
      },
    );
  }
}

// Placeholder removed; real `DashboardScreen` is imported from
// `lib/screen/auth/dashboard_screen.dart`.
