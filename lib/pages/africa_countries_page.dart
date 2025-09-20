import 'package:flutter/material.dart';
import 'zimbabwe_map_page.dart';

class AfricaCountriesPage extends StatelessWidget {
  const AfricaCountriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Africa"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.flag, color: Colors.green),
            title: const Text("Zimbabwe"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ZimbabweMapPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
