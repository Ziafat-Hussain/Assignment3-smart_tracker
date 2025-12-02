import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Position? pos;
  GoogleMapController? mapController;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    await Geolocator.requestPermission();
    Geolocator.getPositionStream().listen((event) {
      setState(() {
        pos = event;
      });
      if (mapController != null) {
        mapController!.animateCamera(
          CameraUpdate.newLatLng(
            LatLng(event.latitude, event.longitude),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return pos == null
        ? const Center(child: Text("Getting location..."))
        : GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(pos!.latitude, pos!.longitude),
        zoom: 15,
      ),
      onMapCreated: (c) => mapController = c,
      markers: {
        Marker(
          markerId: const MarkerId("me"),
          position: LatLng(pos!.latitude, pos!.longitude),
        )
      },
    );
  }
}
