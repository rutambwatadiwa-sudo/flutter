// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:carousel_slider/carousel_slider.dart';

class MarketplacePage extends StatelessWidget {
  const MarketplacePage({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'title': 'Solar Lanterns / Solar Home Lighting Kits', 'items': [
      {'name': 'Lantern A', 'price': '\$50', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoLight', 'advantages': 'Bright, Long-lasting'},
      {'name': 'Lantern B', 'price': '\$70', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarBright', 'advantages': 'Durable, Waterproof'},
    ]},
    {'title': 'Mini Solar Grids', 'items': [
      {'name': 'Grid A', 'price': '\$200', 'image': 'assets/images/product_placeholder.png', 'company': 'GreenGrid', 'advantages': 'Reliable, Easy install'},
      {'name': 'Grid B', 'price': '\$300', 'image': 'assets/images/product_placeholder.png', 'company': 'SunPower', 'advantages': 'Expandable, Efficient'},
    ]},
    {'title': 'Micro-Hydro Power Systems', 'items': [
      {'name': 'Hydro A', 'price': '\$500', 'image': 'assets/images/product_placeholder.png', 'company': 'HydroTech', 'advantages': 'High efficiency'},
      {'name': 'Hydro B', 'price': '\$650', 'image': 'assets/images/product_placeholder.png', 'company': 'AquaPower', 'advantages': 'Low maintenance'},
    ]},
    {'title': 'Wind Micro-Turbines', 'items': [
      {'name': 'Wind A', 'price': '\$400', 'image': 'assets/images/product_placeholder.png', 'company': 'WindCo', 'advantages': 'Compact, Efficient'},
      {'name': 'Wind B', 'price': '\$550', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoWind', 'advantages': 'Durable, Quiet'},
    ]},
    {'title': 'Biogas Digesters', 'items': [
      {'name': 'Biogas A', 'price': '\$350', 'image': 'assets/images/product_placeholder.png', 'company': 'BioEnergy', 'advantages': 'Eco-friendly, Easy install'},
      {'name': 'Biogas B', 'price': '\$450', 'image': 'assets/images/product_placeholder.png', 'company': 'GreenBio', 'advantages': 'Low cost, Efficient'},
    ]},
    {'title': 'Efficient Biomass Stoves / Solar Cookers', 'items': [
      {'name': 'Stove A', 'price': '\$80', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoStove', 'advantages': 'Fuel-saving, Safe'},
      {'name': 'Cooker B', 'price': '\$120', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarCook', 'advantages': 'Portable, Efficient'},
    ]},
    {'title': 'Solar-Powered Water Pumps', 'items': [
      {'name': 'Pump A', 'price': '\$220', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarPumpCo', 'advantages': 'Energy-efficient, Reliable'},
      {'name': 'Pump B', 'price': '\$300', 'image': 'assets/images/product_placeholder.png', 'company': 'GreenPump', 'advantages': 'Low maintenance, Long-lasting'},
    ]},
    {'title': 'Rechargeable Solar Radios / Lanterns', 'items': [
      {'name': 'Radio A', 'price': '\$30', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoRadio', 'advantages': 'Portable, Durable'},
      {'name': 'Lantern B', 'price': '\$45', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarBright', 'advantages': 'Bright, Rechargeable'},
    ]},
    {'title': 'Solar Irrigation Pumps / Treadle Pumps with Solar Assist', 'items': [
      {'name': 'Irrigation A', 'price': '\$250', 'image': 'assets/images/product_placeholder.png', 'company': 'AgroSolar', 'advantages': 'Easy to install, Efficient'},
      {'name': 'Treadle B', 'price': '\$280', 'image': 'assets/images/product_placeholder.png', 'company': 'FarmTech', 'advantages': 'Manual + Solar, Durable'},
    ]},
    {'title': 'Electric Motorbikes Powered via Solar', 'items': [
      {'name': 'Bike A', 'price': '\$1200', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarBike', 'advantages': 'Eco-friendly, Fast'},
      {'name': 'Bike B', 'price': '\$1500', 'image': 'assets/images/product_placeholder.png', 'company': 'GreenMoto', 'advantages': 'Long range, Efficient'},
    ]},
    {'title': 'Solar + Battery Storage Systems (home backup, hybrid systems)', 'items': [
      {'name': 'Storage A', 'price': '\$800', 'image': 'assets/images/product_placeholder.png', 'company': 'PowerBackup', 'advantages': 'Reliable, Hybrid'},
      {'name': 'Storage B', 'price': '\$1200', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarStorage', 'advantages': 'High capacity, Efficient'},
    ]},
    {'title': 'Rooftop Solar PV Systems', 'items': [
      {'name': 'PV A', 'price': '\$1000', 'image': 'assets/images/product_placeholder.png', 'company': 'SunRoof', 'advantages': 'Easy install, Durable'},
      {'name': 'PV B', 'price': '\$1500', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoPV', 'advantages': 'High efficiency, Long-lasting'},
    ]},
    {'title': 'Solar Water Heaters', 'items': [
      {'name': 'Heater A', 'price': '\$400', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarHeat', 'advantages': 'Energy-saving, Fast heating'},
      {'name': 'Heater B', 'price': '\$550', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoHeat', 'advantages': 'Durable, Efficient'},
    ]},
    {'title': 'LED Bulbs (energy-efficient lighting)', 'items': [
      {'name': 'LED A', 'price': '\$10', 'image': 'assets/images/product_placeholder.png', 'company': 'BrightLED', 'advantages': 'Low energy, Long-lasting'},
      {'name': 'LED B', 'price': '\$12', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoLight', 'advantages': 'Bright, Efficient'},
    ]},
    {'title': 'Induction Stoves (powered by solar)', 'items': [
      {'name': 'Stove A', 'price': '\$80', 'image': 'assets/images/product_placeholder.png', 'company': 'SolarCook', 'advantages': 'Fast cooking, Safe'},
      {'name': 'Stove B', 'price': '\$100', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoCook', 'advantages': 'Energy-efficient, Durable'},
    ]},
    {'title': 'Solar-Powered Air Conditioning Systems', 'items': [
      {'name': 'AC A', 'price': '\$800', 'image': 'assets/images/product_placeholder.png', 'company': 'CoolSolar', 'advantages': 'Efficient, Quiet'},
      {'name': 'AC B', 'price': '\$1000', 'image': 'assets/images/product_placeholder.png', 'company': 'GreenAC', 'advantages': 'Low energy, Powerful'},
    ]},
    {'title': 'Electric Vehicles (EVs) and E-Bikes', 'items': [
      {'name': 'EV A', 'price': '\$25000', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoEV', 'advantages': 'Fast, Efficient'},
      {'name': 'E-Bike B', 'price': '\$1200', 'image': 'assets/images/product_placeholder.png', 'company': 'GreenBike', 'advantages': 'Long range, Durable'},
    ]},
    {'title': 'Solar-Powered Chargers for phones/devices', 'items': [
      {'name': 'Charger A', 'price': '\$20', 'image': 'assets/images/product_placeholder.png', 'company': 'SunCharge', 'advantages': 'Portable, Fast charging'},
      {'name': 'Charger B', 'price': '\$25', 'image': 'assets/images/product_placeholder.png', 'company': 'EcoCharge', 'advantages': 'Compact, Durable'},
    ]},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Corporate Marketplace"),
        backgroundColor: Colors.green[800],
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: categories.length,
        itemBuilder: (context, categoryIndex) {
          final category = categories[categoryIndex];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    Expanded(child: _buildAnimatedGradientTitle(category['title'], categoryIndex)),
                    IconButton(
                      icon: const Icon(Icons.compare_arrows, color: Colors.green),
                      onPressed: () {
                        _showCompareCarousel(context, category['items']);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: category['items'].length,
                  itemBuilder: (context, itemIndex) {
                    final Map<String, String> product = Map<String, String>.from(category['items'][itemIndex]);
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _buildProductCard(product, itemIndex),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAnimatedGradientTitle(String title, int index) {
    return Animate(
      effects: [
        FadeEffect(duration: 500.ms, delay: (index * 100).ms),
        SlideEffect(duration: 500.ms, delay: (index * 100).ms, begin: const Offset(0, 0.3), end: Offset.zero),
      ],
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Color(0xFF69F0AE), Color(0xFF00C853)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
        child: Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, String> product, int index) {
    return Animate(
      effects: [
        FadeEffect(duration: 500.ms, delay: (index * 100).ms),
        const SlideEffect(begin: Offset(0, 0.2), end: Offset(0, 0)),
      ],
      child: GestureDetector(
        onTap: () {},
        child: Container(
          width: 160,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.green.withOpacity(0.2), blurRadius: 6, offset: const Offset(2, 4)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.asset(product['image']!, height: 120, width: double.infinity, fit: BoxFit.cover),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(product['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(product['price']!, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green[800])),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    minimumSize: const Size(double.infinity, 36),
                  ),
                  child: const Text("View"),
                ),
              ),
            ],
          ),
        ).animate().scale(duration: 200.ms, begin: const Offset(1, 1), end: const Offset(1.02, 1.02), curve: Curves.easeInOut),
      ),
    );
  }

  void _showCompareCarousel(BuildContext context, List<dynamic> products) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(12),
          child: SizedBox(
            height: 400,
            child: CarouselSlider.builder(
              itemCount: products.length,
              itemBuilder: (context, index, realIndex) {
                final Map<String, String> product = Map<String, String>.from(products[index]);
                return Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.green.withOpacity(0.2), blurRadius: 6, offset: const Offset(2, 4))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                          child: Image.asset(product['image']!, height: 150, width: double.infinity, fit: BoxFit.cover),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(product['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(product['price']!, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green[800])),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text('Company: ${product['company']!}'),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                          child: Text('Advantages: ${product['advantages']!}'),
                        ),
                      ],
                    ),
                  ),
                );
              },
              options: CarouselOptions(height: 380, enlargeCenterPage: true, enableInfiniteScroll: false),
            ),
          ),
        );
      },
    );
  }
}
