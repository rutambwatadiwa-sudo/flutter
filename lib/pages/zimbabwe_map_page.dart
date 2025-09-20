import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class EcoLocation {
  final String name;
  final String description;
  final LatLng position;
  final String? phone;
  final String? email;
  final String? website;

  EcoLocation({
    required this.name,
    required this.description,
    required this.position,
    required this.phone,
    required this.email,
    required this.website,
  });
}

class ZimbabweMapPage extends StatefulWidget {
  const ZimbabweMapPage({super.key});

  @override
  State<ZimbabweMapPage> createState() => _ZimbabweMapPageState();
}

class _ZimbabweMapPageState extends State<ZimbabweMapPage> {
  String selectedStyle = "OSM";
  String searchQuery = "";
  bool showOnlyMatches = false;
  late List<EcoLocation> filteredLocations;
  final MapController mapController = MapController();

  final List<EcoLocation> ecoLocations = [
    EcoLocation(
      name: "Solar Shack",
      description: "Solar energy equipment supplier.",
      position: const LatLng(-17.790303067385956, 31.064361823672844),
      phone: "+263 772 57 28 10",
      email: "info@solarzim.com",
      website: "solarshack.co.zw",
    ),
    EcoLocation(
      name: "PetrecoZim",
      description: "A plastic recycling company.",
      position: const LatLng(-17.787441223612507, 31.042318194836895),
      phone: "",
      email: ".",
      website: "",
    ),
    EcoLocation(
      name: "Hwange Wildlife Safaris",
      description: "Protects wildlife and natural habitats.",
      position: const LatLng(-18.624728206592362, 26.870848023697498),
      phone: "0772465555",
      email: ".",
      website: "https://hwangewildlifesafaris.com/",
    ),
    EcoLocation(
      name: "Climate Action Network Zimbabwe",
      description:
          "Climate Action Network Zimbabwe (CANZIM) is a national coalition of civil society organizations.",
      position: const LatLng(-19.0154, 29.1549),
      phone: "+263 71 567 8123",
      email: ".",
      website: "",
    ),
    EcoLocation(
      name: "Environmental Management Agency Zimbabwe",
      description:
          "Oversees sustainable management of natural resources and protects the environment.",
      position: const LatLng(-17.78342857570375, 30.987018494836914),
      phone: "08677006244",
      email: ".",
      website: "http://www.ema.co.zw/",
    ),
  ];

  final Map<String, String> mapStyles = {
    "OSM": "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
    "Carto Light": "https://basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png",
    "Carto Dark": "https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png",
  };

  @override
  void initState() {
    super.initState();
    filteredLocations = ecoLocations;
  }

  Color getMarkerColor(EcoLocation loc) {
    if (searchQuery.isNotEmpty &&
        (loc.name.toLowerCase().contains(searchQuery) ||
            loc.description.toLowerCase().contains(searchQuery))) {
      return Colors.green;
    }
    return Colors.blue;
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredLocations = ecoLocations.where((loc) {
        return loc.name.toLowerCase().contains(searchQuery) ||
            loc.description.toLowerCase().contains(searchQuery);
      }).toList();

      if (filteredLocations.isNotEmpty) {
        final first = filteredLocations.first;
        mapController.move(first.position, 12.0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<EcoLocation> displayedLocations = showOnlyMatches && searchQuery.isNotEmpty
        ? filteredLocations
        : ecoLocations;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Eco Services in Zimbabwe'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.settings),
            onSelected: (value) {
              if (value == 'Reset View') {
                // ignore: prefer_const_constructors
                mapController.move(LatLng(-18.9, 29.8), 6.0);
              } else if (value.startsWith('Style:')) {
                setState(() {
                  selectedStyle = value.replaceFirst('Style: ', '');
                });
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'Reset View',
                child: Text('Reset Map View'),
              ),
              ...mapStyles.keys.map((style) => PopupMenuItem(
                    value: 'Style: $style',
                    child: Text('Map Style: $style'),
                  )),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search solar or supplier',
                prefixIcon: const Icon(Icons.search),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: updateSearch,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Text("Show only matching locations"),
                Switch(
                  value: showOnlyMatches,
                  onChanged: (value) {
                    setState(() {
                      showOnlyMatches = value;
                    });
                  },
                  activeColor: Colors.green,
                ),
              ],
            ),
          ),
          Expanded(
            child: FlutterMap(
              mapController: mapController,
              options: const MapOptions(
                initialCenter: LatLng(-18.9, 29.8),
                initialZoom: 6.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: mapStyles[selectedStyle]!,
                  userAgentPackageName: 'com.example.eco_map',
                ),
                MarkerLayer(
                  markers: displayedLocations.map((location) {
                    return Marker(
                      point: location.position,
                      width: 40,
                      height: 40,
                      child: GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text(location.name),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(location.description),
                                  const SizedBox(height: 8),
                                  if (location.phone != null &&
                                      location.phone!.isNotEmpty)
                                    Text("📞 ${location.phone}"),
                                  if (location.email != null &&
                                      location.email!.isNotEmpty)
                                    Text("✉️ ${location.email}"),
                                  if (location.website != null &&
                                      location.website!.isNotEmpty)
                                    Text("🌐 ${location.website}"),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(ctx).pop(),
                                  child: const Text("Close"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Icon(
                          Icons.location_pin,
                          color: getMarkerColor(location),
                          size: 30,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}






