import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/onboarding_page.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Pages
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/student_home_page.dart';
import 'pages/corporate_home_page.dart';
import 'pages/student_account_page.dart';
import 'pages/corporate_account_page.dart';
import 'pages/nova_bot_page.dart';
import 'pages/recycling_rush_intro.dart';
import 'pages/map_page.dart';
import 'pages/marketplace_page.dart';
import 'pages/policies_page.dart';
import 'pages/weather_screen.dart';
import 'pages/splash_screen.dart';

// Providers
import 'providers/locale_provider.dart';
import 'l10n/s.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: "assets/.env");

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );

  final prefs = await SharedPreferences.getInstance();
  final savedLocaleCode = prefs.getString('locale') ?? 'en';
  final savedLocale = Locale(savedLocaleCode);

  runApp(
    DevicePreview(
      enabled: true,
      builder: (_) => ProviderScope(
        overrides: [
          localeProvider.overrideWithValue(StateController(savedLocale)),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      locale: locale,
      supportedLocales: S.supportedLocales,
      localizationsDelegates: const [
        ...S.localizationsDelegates,
      ],
      home: const SplashScreen(),
      routes: {
        '/auth': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/account/student': (context) => const StudentAccountPage(), // remove const
        '/account/corporate': (context) => const CorporateAccountPage(), // remove const
        '/onboarding': (context) => const OnboardingPage(),
        '/home/student': (context) => const StudentHomePage(),
        '/home/corporate': (context) => const CorporateHomePage(),
      },
    );
  }
}

// MainNavigation widget dynamically selects pages based on package
class MainNavigation extends StatefulWidget {
  final String package; // 'student' or 'corporate'
  final String userId; // optional: pass to user-related pages
  const MainNavigation({super.key, required this.package, required this.userId});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    if (widget.package == 'student') {
      _pages = [
        const StudentHomePage(),
        NovaBotPage(locale: 'en', userName: widget.userId),
        const RecyclingRushIntro(),
        const WeatherScreen(),
        const StudentAccountPage(), 
      ];
    } else {
      _pages = [
        const CorporateHomePage(),
        const MapHomePage(),
        const MarketplacePage(),
        const PolicyListScreen(),
        const CorporateAccountPage(), 
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        items: widget.package == 'student'
            ? const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
                BottomNavigationBarItem(icon: Icon(Icons.sports_esports), label: "Games"),
                BottomNavigationBarItem(icon: Icon(Icons.umbrella_outlined), label: "Weather"),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
              ]
            : const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
                BottomNavigationBarItem(icon: Icon(Icons.store), label: "Marketplace"),
                BottomNavigationBarItem(icon: Icon(Icons.policy), label: "Policies"),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
              ],
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

