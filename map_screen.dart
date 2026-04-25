import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../constants.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;
  final LatLng _center = const LatLng(30.0444, 31.2357); // القاهرة كمثال

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("خريطة الصيدليات", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primary,
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(target: _center, zoom: 14.0),
            markers: {
              Marker(markerId: MarkerId("ph1"), position: LatLng(30.045, 31.236), infoWindow: InfoWindow(title: "صيدلية مصر")),
              Marker(markerId: MarkerId("ph2"), position: LatLng(30.043, 31.234), infoWindow: InfoWindow(title: "صيدلية العزبي")),
            },
          ),
          Positioned(
            top: 10,
            left: 10,
            right: 10,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _filterChip("مفتوح 24 ساعة"),
                  _filterChip("دليفري"),
                  _filterChip("الأقرب"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(label, style: TextStyle(fontSize: 12)),
        backgroundColor: Colors.white,
        elevation: 2,
      ),
    );
  }
}
