import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:latlong2/latlong.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String maptilerKey =
        dotenv.isInitialized ? dotenv.env['MAPTILER_KEY'] ?? '' : '';

    final double lat1 = double.parse(dotenv.env['LOCATION1_LAT']!);
    final double lng1 = double.parse(dotenv.env['LOCATION1_LNG']!);
    final double lat2 = double.parse(dotenv.env['LOCATION2_LAT']!);
    final double lng2 = double.parse(dotenv.env['LOCATION2_LNG']!);

    final LatLng location1 = LatLng(lat1, lng1);
    final LatLng location2 = LatLng(lat2, lng2);

    print('MapTiler key: $maptilerKey');

    final mapController = MapController();

    return Scaffold(
      appBar: AppBar(title: const Text('Mapa con MapTiler')),
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: location1,
              initialZoom: 10,
              minZoom: 4,
              maxZoom: 18,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all, // permite zoom, arrastre, rotar
              ),
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://api.maptiler.com/maps/streets-v2/{z}/{x}/{y}.png?key=$maptilerKey',
                userAgentPackageName: 'com.example.ubi_geo',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: location1,
                    width: 80,
                    height: 80,
                    child: const Icon(
                      Icons.location_on,
                      size: 40,
                      color: Colors.red,
                    ),
                  ),
                  Marker(
                    point: location2,
                    width: 80,
                    height: 80,
                    child: const Icon(
                      Icons.location_on,
                      size: 40,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Botones de zoom
          Positioned(
            right: 10,
            bottom: 20,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'zoom_in',
                  mini: true,
                  onPressed: () {
                    mapController.move(
                      mapController.camera.center,
                      mapController.camera.zoom + 1,
                    );
                  },
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 8),
                FloatingActionButton(
                  heroTag: 'zoom_out',
                  mini: true,
                  onPressed: () {
                    mapController.move(
                      mapController.camera.center,
                      mapController.camera.zoom - 1,
                    );
                  },
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
