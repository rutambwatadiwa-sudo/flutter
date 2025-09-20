import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/country_selection_page.dart';

class MapHomePage extends StatelessWidget {
  const MapHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> continents = [
      {'name': 'Africa', 'locked': false},
      {'name': 'Asia', 'locked': true},
      {'name': 'Europe', 'locked': true},
      {'name': 'Americas', 'locked': true},
      {'name': 'Oceania', 'locked': true},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Eco Map'),
        backgroundColor: const Color(0xFF66bb6a), // Slight green
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: continents.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final continent = continents[index];
            final String name = continent['name'] as String;
            final bool locked = continent['locked'] as bool;

            return GestureDetector(
              onTap: !locked
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CountrySelectionPage(continent: name),
                        ),
                      );
                    }
                  : null,
              child: Stack(
                children: [
                  // Gradient container
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF004d26), Color(0xFF66bb6a)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                 
                  if (locked)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.4),
                        ),
                        child: Center(
                          child: Transform.rotate(
                            angle: -0.3, 
                            child: const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.lock, color: Colors.white, size: 40),
                                SizedBox(height: 8),
                                Text(
                                  'Coming Soon',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}




