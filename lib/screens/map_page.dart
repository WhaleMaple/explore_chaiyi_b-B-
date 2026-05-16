import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../data/mock_data.dart';
import 'detail_page.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  String keyword = '';

  @override
  Widget build(BuildContext context) {
    final filteredPlaces = mockPlaces.where((p) {
      return p.name.contains(keyword) ||
          p.category.contains(keyword) ||
          p.tags.any((tag) => tag.contains(keyword));
    }).toList();

    final center = const LatLng(23.4801, 120.4499);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: '搜尋地圖上的景點、美食、活動',
              filled: true,
              fillColor: Colors.lightBlue.shade50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onChanged: (value) {
              setState(() => keyword = value);
            },
          ),
        ),

        Expanded(
          child: FlutterMap(
            options: MapOptions(
              initialCenter: center,
              initialZoom: 14,
              onTap: (tapPosition, point) {
                showModalBottomSheet(
                  context: context,
                  builder: (_) => ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text(
                        '附近推薦',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...filteredPlaces.map(
                            (place) => ListTile(
                          leading: Icon(
                            place.category == '美食'
                                ? Icons.restaurant
                                : Icons.place,
                            color: place.category == '美食'
                                ? Colors.orange
                                : Colors.green,
                          ),
                          title: Text(place.name),
                          subtitle: Text(place.category),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(place: place),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.explore_chiayi',
              ),
              MarkerLayer(
                markers: filteredPlaces.map((place) {
                  return Marker(
                    point: LatLng(place.lat, place.lng),
                    width: 50,
                    height: 50,
                    child: IconButton(
                      icon: Icon(
                        place.category == '美食'
                            ? Icons.restaurant
                            : Icons.location_on,
                        color: place.category == '美食'
                            ? Colors.orange
                            : Colors.red,
                        size: 34,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailPage(place: place),
                          ),
                        );
                      },
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}