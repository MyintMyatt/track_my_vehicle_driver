import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget{
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final _mapController = MapController();
  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: _mapController,
        options: MapOptions(
          initialCenter: LatLng(16.8409, 96.1735), // Yangon
          initialZoom: 15,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'dev.orion.track-my-vehicle',
          ),
          //
          // RichAttributionWidget(attributions: [
          //   TextSourceAttribution('Track My Vehicle', onTap: () => print('hello'))
          // ]),

          CurrentLocationLayer(
            positionStream: const LocationMarkerDataStreamFactory().fromGeolocatorPositionStream(),
              alignPositionOnUpdate: AlignOnUpdate.always,
              style: LocationMarkerStyle(
                marker: DefaultLocationMarker(
                  child: Icon(Icons.location_pin, color: Colors.white,),
                ),
                markerSize: Size(35, 35),
                markerDirection: MarkerDirection.heading
              ),
          )
        ]);
  }
}