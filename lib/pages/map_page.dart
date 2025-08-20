import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  // List marker dinamis
  final List<Marker> _markers = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("OpenStreetMap - Marker Dinamis")),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: const LatLng(-6.200000, 106.816666), // Jakarta
          initialZoom: 13,
          // Tambah marker saat map di-tap
          onTap: (tapPosition, point) {
            setState(() {
              _markers.add(
                Marker(
                  point: point,
                  width: 80,
                  height: 80,
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 40,
                  ),
                ),
              );
            });
          },
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          MarkerLayer(markers: _markers),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _markers.clear(); // hapus semua marker
          });
        },
        child: const Icon(Icons.delete),
      ),
    );
  }
}
