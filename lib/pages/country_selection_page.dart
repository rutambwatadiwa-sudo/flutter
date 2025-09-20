import 'package:flutter/material.dart';
import 'zimbabwe_map_page.dart';

class Country {
  final String name;
  final Widget? page;
  final bool comingSoon;

  const Country({
    required this.name,
    this.page,
    this.comingSoon = false,
  });
}

class CountrySelectionPage extends StatelessWidget {
  final String continent;
  const CountrySelectionPage({super.key, required this.continent});

  @override
  Widget build(BuildContext context) {
    final List<Country> countries = [
      const Country(name: 'Zimbabwe', page: ZimbabweMapPage()),
      const Country(name: 'South Africa', comingSoon: true),
      const Country(name: 'Kenya', comingSoon: true),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9), // pale green
      appBar: AppBar(
        elevation: 4,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF004d26), Color(0xFF66bb6a)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(continent),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: countries.length,
          itemBuilder: (context, index) {
            final country = countries[index];

            return GestureDetector(
              onTap: country.comingSoon
                  ? null
                  : () {
                      if (country.page != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => country.page!),
                        );
                      }
                    },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: country.comingSoon
                      ? LinearGradient(
                          colors: [Colors.grey.shade300, Colors.grey.shade200],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : const LinearGradient(
                          colors: [Color(0xFF004d26), Color(0xFF66bb6a)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            country.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: country.comingSoon ? Colors.grey[700] : Colors.white,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          if (country.comingSoon)
                            const Text(
                              'Coming Soon',
                              style: TextStyle(
                                fontStyle: FontStyle.italic,
                                color: Colors.grey,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Icon(
                      country.comingSoon ? Icons.lock : Icons.arrow_forward_ios,
                      color: country.comingSoon ? Colors.grey : Colors.white,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}




