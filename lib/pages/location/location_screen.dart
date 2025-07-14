import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:training_flutter/utils/location_util.dart';

import '../../widgets/map_widget.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final LocationUtil _locationUtil = LocationUtil();
  LocationData? _locationData;
  bool _loading = false;

  Future<void> _getLocation() async {
    setState(() {
      _loading = true;
    });

    final location = await _locationUtil.getCurrentLocation();

    setState(() {
      _locationData = location;
      _loading = false;
    });
  }

  bool isValidLocation(LocationData? data) {
    return data != null &&
        data.latitude != null &&
        data.longitude != null &&
        data.latitude!.isFinite &&
        data.longitude!.isFinite;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Location')),
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: _getLocation,
              label: const Text("get location"),
              icon: const Icon(Icons.location_on_outlined),
            ),
          ),
          Expanded(
            child:
                _loading
                    ? const Center(child: CircularProgressIndicator())
                    : isValidLocation(_locationData)
                    ? MapWidget(locationData: _locationData!)
                    : const Center(child: Text('Location not available')),
          ),
        ],
      ),
    );
  }
}
