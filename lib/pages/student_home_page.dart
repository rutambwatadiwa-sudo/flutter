// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../l10n/app_strings.dart';
import 'nova_bot_page.dart';
import 'news_page.dart';
import 'recycling_rush_intro.dart';
import 'weather_screen.dart';
import 'student_account_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StudentHomePage extends StatefulWidget {
  const StudentHomePage({super.key});

  @override
  State<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  String _locale = 'en';
  late AppStrings strings;
  int _currentIndex = 0;

List<String> get carouselFacts => [
  strings.getString("carouselFact1"),
  strings.getString("carouselFact2"),
  strings.getString("carouselFact3"),
  strings.getString("carouselFact4"),
  strings.getString("carouselFact5"),
];


  @override
  void initState() {
    super.initState();
    strings = AppStrings(_locale);
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLocale = prefs.getString('locale') ?? 'en';
    setState(() {
      _locale = savedLocale;
      strings = AppStrings(_locale);
    });
  }

  void _toggleLanguage(String languageCode) async {
    setState(() {
      _locale = languageCode;
      strings = AppStrings(_locale);
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', languageCode);
  }

  String get username {
    final user = Supabase.instance.client.auth.currentUser;
    final metadata = user?.userMetadata;
    return metadata?['username'] ?? user?.email?.split('@')[0] ?? "User";
  }

  List<Widget> get _pages => [
        _homeTab(),
        NovaBotPage(locale: _locale, userName: username),
        const RecyclingRushIntro(),
        const WeatherScreen(),
        const StudentAccountPage(),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 3,
        title: const Text("ECO BLANC",          
         style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 3, 88, 7),
          ),
        ),
        actions: [
          DropdownButton<String>(
            underline: const SizedBox(),
            value: _locale,
            icon: const Icon(Icons.language, color: Colors.green),
            items: const [
              DropdownMenuItem(value: 'en', child: Text("English")),
              DropdownMenuItem(value: 'sn', child: Text("Shona")),
            ],
            onChanged: (value) {
              if (value != null) _toggleLanguage(value);
            },
          ),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color.fromARGB(255, 9, 228, 20),
        unselectedItemColor: const Color.fromARGB(255, 116, 115, 115),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
          BottomNavigationBarItem(icon: Icon(Icons.sports_esports), label: "Games"),
          BottomNavigationBarItem(icon: Icon(Icons.umbrella_outlined), label: "Weather"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  Widget _homeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CarouselSlider(
            items: carouselFacts
                .map((fact) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          fact,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ))
                .toList(),
            options: CarouselOptions(
              height: 120,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              enlargeCenterPage: true,
              viewportFraction: 0.8,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.1,
            children: [
              _buildFeatureCard(
                title: strings.getString("aiAssistant"),
                icon: Icons.smart_toy,
                offline: false,
                onTap: () {
                  setState(() => _currentIndex = 1);
                },
              ),
              _buildFeatureCard(
                title: strings.getString("ecoGames"),
                icon: Icons.sports_esports,
                offline: true,
                onTap: () {
                  setState(() => _currentIndex = 2);
                },
              ),
              _buildFeatureCard(
                title: strings.getString("newsUpdates"),
                icon: Icons.article,
                offline: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NewsPage()),
                  );
                },
              ),
              _buildFeatureCard(
                title: strings.getString("takeAction"),
                icon: Icons.check_circle,
                offline: true,
                onTap: () {},
              ),
              _buildFeatureCard(
                title: strings.getString("community"),
                icon: Icons.people,
                offline: false,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required IconData icon,
    required bool offline,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          // ignore: prefer_const_literals_to_create_immutables
          boxShadow: [
            const BoxShadow(
              color: Color.fromARGB(255, 140, 138, 138),
              blurRadius: 6,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: const Color.fromARGB(255, 31, 230, 41), size: 40),
              const Spacer(),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.green[700],
                ),
              ),
              const SizedBox(height: 6),
              offline
                  ? const Icon(Icons.offline_bolt, color: Colors.red, size: 18)
                  : const Icon(Icons.wifi, color: Color.fromARGB(255, 31, 216, 40), size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
