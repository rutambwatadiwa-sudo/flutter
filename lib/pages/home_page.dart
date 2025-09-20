import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/recycling_rush_intro.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_strings.dart';
import 'nova_bot_page.dart';
import 'news_page.dart';
import 'marketplace_page.dart';
import 'policies_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _locale = 'en';
  late AppStrings strings;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with title + language toggle
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    strings.getString("appTitle"),
                    style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 30),
                  ),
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
              const SizedBox(height: 20),

              // Sensor Data container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF004d26), Color(0xFF66bb6a)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.getString("sensorData"),
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    const Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Air: 22 AQI", style: TextStyle(color: Colors.white70)),
        Text("CO₂: 5.4 kg", style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        )),
      ],
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("↓ 0.8 kg", style: TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    ),
  ],
),

                           

                    const SizedBox(height: 15),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(strings.getString("viewDetails")),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Grid of feature cards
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              NovaBotPage(locale: _locale, userName: "User"),
                        ),
                      );
                    },
                  ),
                  _buildFeatureCard(
                    title: strings.getString("ecoGames"),
                    icon: Icons.sports_esports,
                    offline: true,
                    onTap: () {
                       Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const RecyclingRushIntro()),
                      );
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
                  _buildFeatureCard(
                    title: strings.getString("marketplace"),
                    icon: Icons.store,
                    offline: false,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const MarketplacePage()),
                      );
                    },
                  ),
                  _buildFeatureCard(
                    title: strings.getString("policies"),
                    icon: Icons.policy,
                    offline: true,
                    onTap: () {
                      Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PolicyListScreen()),
    );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
       
    );
  }

  Widget _buildFeatureCard(
      {required String title,
      required IconData icon,
      required bool offline,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Colors.green, size: 40),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.green),
              ),
              const SizedBox(height: 6),
              offline
                  ? const Icon(Icons.offline_bolt, color: Colors.red, size: 18)
                  : const Icon(Icons.wifi, color: Colors.green, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

