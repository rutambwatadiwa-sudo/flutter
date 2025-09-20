import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../l10n/app_strings.dart';

class CorporateAccountPage extends StatefulWidget {
  final String locale;
  final String? username; // Passed from sign-up
  final String? role;     // Optional role passed from sign-up
  const CorporateAccountPage({super.key, this.locale = 'en', this.username, this.role});

  @override
  State<CorporateAccountPage> createState() => _CorporateAccountPageState();
}

class _CorporateAccountPageState extends State<CorporateAccountPage> {
  bool _notifications = true;
  late AppStrings strings;

  @override
  void initState() {
    super.initState();
    strings = AppStrings(widget.locale);
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final metadata = user?.userMetadata ?? {};

    // Use passed username first, then metadata, then email
    final username = widget.username ?? metadata['name'] ?? user?.email?.split('@')[0] ?? "Company";
    final role = widget.role ?? metadata['package'] ?? strings.getString("corporateManager");

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // Top header with gradient
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF004d26), Color(0xFF66bb6a)]),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Text(username[0].toUpperCase(),
                      style: const TextStyle(fontSize: 32, color: Colors.green)),
                ),
                const SizedBox(height: 12),
                Text(username,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(role, style: const TextStyle(color: Colors.white70, fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications, color: Colors.orange),
                  title: Text(strings.getString("notifications")),
                  trailing: Switch(
                    value: _notifications,
                    onChanged: (val) => setState(() => _notifications = val),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.lock, color: Colors.green),
                  title: Text(strings.getString("privacySecurity")),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: Text(strings.getString("signOut")),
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
}
