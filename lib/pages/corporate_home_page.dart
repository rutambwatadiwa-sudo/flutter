import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_strings.dart';
import 'nova_bot_page.dart';
import 'news_page.dart';
import 'marketplace_page.dart';
import 'policies_page.dart';
import 'map_page.dart';
import 'corporate_account_page.dart';

class CorporateHomePage extends StatefulWidget {
  const CorporateHomePage({super.key});

  @override
  State<CorporateHomePage> createState() => _CorporateHomePageState();
}

class _CorporateHomePageState extends State<CorporateHomePage>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  String _locale = 'en';
  late AppStrings strings;

  late List<Widget> _pages;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    strings = AppStrings(_locale);

    _pages = [
      _HomeDashboard(
        locale: _locale,
        strings: strings,
        toggleLanguage: _toggleLanguage,
      ),
      const MapHomePage(),
      const MarketplacePage(),
      const PolicyListScreen(),
      const CorporateAccountPage(),
    ];

    _loadLocale();

    _animationController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _animationController.forward();
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLocale = prefs.getString('locale') ?? 'en';
    setState(() {
      _locale = savedLocale;
      strings = AppStrings(_locale);
      _pages[0] = _HomeDashboard(
        locale: _locale,
        strings: strings,
        toggleLanguage: _toggleLanguage,
      );
    });
  }

  Future<void> _toggleLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', languageCode);
    setState(() {
      _locale = languageCode;
      strings = AppStrings(_locale);
      _pages[0] = _HomeDashboard(
        locale: _locale,
        strings: strings,
        toggleLanguage: _toggleLanguage,
      );
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green[700],
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home_filled),
              label: strings.getString("home")),
          BottomNavigationBarItem(
              icon: const Icon(Icons.map),
              label: strings.getString("mapping")),
          BottomNavigationBarItem(
              icon: const Icon(Icons.store),
              label: strings.getString("marketplace")),
          BottomNavigationBarItem(
              icon: const Icon(Icons.policy),
              label: strings.getString("policies")),
          BottomNavigationBarItem(
              icon: const Icon(Icons.person),
              label: strings.getString("account")),
        ],
      ),
    );
  }
}

class _HomeDashboard extends StatefulWidget {
  final String locale;
  final AppStrings strings;
  final Future<void> Function(String) toggleLanguage;

  const _HomeDashboard({
    required this.locale,
    required this.strings,
    required this.toggleLanguage,
  });

  @override
  State<_HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<_HomeDashboard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _offsetAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildFeatureCard({
    required String title,
    required IconData icon,
    required bool offline,
    required VoidCallback onTap,
  }) {
    return SlideTransition(
      position: _offsetAnimation,
      child: GestureDetector(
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
                      fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green),
                ),
                const SizedBox(height: 6),
                offline
                    ? const Icon(Icons.offline_bolt, color: Colors.red, size: 18)
                    : const Icon(Icons.wifi, color: Colors.green, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: title + language toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.strings.getString("ecoBlanc"),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                      color: Color.fromARGB(255, 16, 130, 20)),
                ),
                DropdownButton<String>(
                  underline: const SizedBox(),
                  value: widget.locale,
                  icon: const Icon(Icons.language,
                      color: Color.fromARGB(255, 92, 183, 95)),
                  items: const [
                    DropdownMenuItem(value: 'en', child: Text("English")),
                    DropdownMenuItem(value: 'sn', child: Text("Shona")),
                  ],
                  onChanged: (value) {
                    if (value != null) widget.toggleLanguage(value);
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
                    widget.strings.getString("sensorData"),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.strings.getString("airQuality"),
                            style: const TextStyle(color: Colors.white70),
                          ),
                          Text(
                            widget.strings.getString("co2Emission"),
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.strings.getString("co2Reduction"),
                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Feature cards grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.1,
              children: [
                _buildFeatureCard(
                  title: widget.strings.getString("aiAssistant"),
                  icon: Icons.smart_toy,
                  offline: false,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => NovaBotPage(locale: widget.locale)
),
                    );
                  },
                ),
                _buildFeatureCard(
                  title: widget.strings.getString("newsUpdates"),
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
                  title: widget.strings.getString("community"),
                  icon: Icons.people,
                  offline: false,
                  onTap: () {},
                ),
                _buildFeatureCard(
                  title: widget.strings.getString("marketplace"),
                  icon: Icons.store,
                  offline: false,
                  onTap: () {
                   
                  },
                ),
                _buildFeatureCard(
                  title: widget.strings.getString("policies"),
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
    );
  }
}
