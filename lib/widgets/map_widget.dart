import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

class MapWidget extends StatelessWidget {
  final LocationData locationData;
  const MapWidget({super.key, required this.locationData});

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(locationData.latitude!, locationData.longitude!),
        initialZoom: 15,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.training_flutter',
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: LatLng(locationData.latitude!, locationData.longitude!),
              width: 40,
              height: 40,
              child: const Icon(Icons.location_on, size: 40, color: Colors.red),
            ),
          ],
        ),
      ],
    );
  }
}
