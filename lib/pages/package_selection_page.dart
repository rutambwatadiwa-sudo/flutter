import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_1/main.dart';

class PackageSelectionPage extends StatefulWidget {
  final String userId;
  const PackageSelectionPage({super.key, required this.userId});
  
  get package => null;

  @override
  State<PackageSelectionPage> createState() => _PackageSelectionPageState();
}

class _PackageSelectionPageState extends State<PackageSelectionPage> {
  bool _isLoading = false;

  Future<void> _selectPackage(String package) async {
    setState(() => _isLoading = true);

    try {
      // Save package to Supabase
      await Supabase.instance.client
          .from('profiles')
          .update({'package': package})
          .eq('id', widget.userId);

      // Navigate to MainNavigation with dynamic package
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
         builder: (_) => MainNavigation(package: widget.package, userId: '',),

        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error selecting package: $e")),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose Your Package"),
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Select a package to continue",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _isLoading ? null : () => _selectPackage('student'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 60),
                  ),
                  child: const Text("Student Package",
                      style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _isLoading ? null : () => _selectPackage('corporate'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: const Size(double.infinity, 60),
                  ),
                  child: const Text("Corporate Package",
                      style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
          ),
          if (_isLoading)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
