// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../l10n/app_strings.dart';
import 'language_service.dart';

class StudentAccountPage extends StatefulWidget {
  final String locale;
  final String? username; // passed from sign-up
  const StudentAccountPage({super.key, this.locale = 'en', this.username});

  @override
  State<StudentAccountPage> createState() => _StudentAccountPageState();
}

class _StudentAccountPageState extends State<StudentAccountPage> {
  late AppStrings strings;
  String _language = "English";
  bool _notifications = true;

  @override
  void initState() {
    super.initState();
    strings = AppStrings(widget.locale);
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    String savedLang = await LanguageService.getLanguage();
    setState(() => _language = savedLang);
  }

  Future<void> _changeLanguage(String lang) async {
    await LanguageService.saveLanguage(lang);
    setState(() {
      _language = lang;
      strings = AppStrings(lang == "English" ? 'en' : 'sn');
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final metadata = user?.userMetadata;

    // Use passed username first, then metadata, then fallback to email or default
    final username =
        widget.username ?? metadata?['name'] ?? user?.email?.split('@')[0] ?? strings.getString("user");
    final package = metadata?['package'] ?? strings.getString("student");

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF004d26), Color(0xFF66bb6a)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              children: [
                Text(
                  username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 800.ms)
                    .slideY(begin: 0.3, end: 0),
                const SizedBox(height: 6),
                Text(
                  package,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 800.ms, delay: 200.ms)
                    .slideY(begin: 0.3, end: 0),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Tip container
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFB9F6CA), Color(0xFF69F0AE)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              strings.getString("studentTip"),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            )
                .animate()
                .fadeIn(duration: 900.ms)
                .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1))
                .slideY(begin: 0.2, end: 0),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _animatedListTile(
                  icon: Icons.language,
                  title: strings.getString("language"),
                  subtitle: _language,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => ListView(
                        children: [
                          ListTile(
                            title: Text(strings.getString("english")),
                            onTap: () {
                              _changeLanguage("English");
                              Navigator.pop(context);
                            },
                          ),
                          ListTile(
                            title: Text(strings.getString("shona")),
                            onTap: () {
                              _changeLanguage("Shona");
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
                _animatedSwitchTile(
                  icon: Icons.notifications,
                  title: strings.getString("notifications"),
                  value: _notifications,
                  onChanged: (val) => setState(() => _notifications = val),
                ),
                _animatedListTile(
                  icon: Icons.lock,
                  title: strings.getString("privacySecurity"),
                  onTap: () {},
                ),
                _animatedListTile(
                  icon: Icons.logout,
                  title: strings.getString("signOut"),
                  iconColor: Colors.red,
                  onTap: () async {
                    await Supabase.instance.client.auth.signOut();
                    if (context.mounted) {
                      Navigator.pushReplacementNamed(context, '/auth');
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _animatedListTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    Color iconColor = Colors.green,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ).animate().fadeIn(duration: 700.ms).slideX(begin: -0.2);
  }

  Widget _animatedSwitchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Icon(icon, color: Colors.orange),
      title: Text(title),
      value: value,
      onChanged: onChanged,
    ).animate().fadeIn(duration: 700.ms).slideX(begin: -0.2);
  }
}


