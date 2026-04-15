import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:flutter_map_marker_popup/flutter_map_marker_popup.dart';
import 'package:latlong2/latlong.dart';
import 'package:track_my_vehicle_driver/data/client/car_way/way_points_client.dart';
import 'package:track_my_vehicle_driver/data/model/way_points_info.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final _mapController = MapController();
  late final List<WayPointsInfo> wayPointsInfo;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    wayPointsInfo = getWayInfo();
    WayPointsClient.instance().sendLocationUpdate('W-000001');
  }

  List<WayPointsInfo> getWayInfo(){
    return WayPointsClient.instance().fetchPointsByWay();
  }

  @override
  Widget build(BuildContext context) {

    getMaker() {
      return wayPointsInfo
          .map(
            (point) => Marker(
              point: point.location,
              height: 20,
              width: 20,
              child: const Icon(Icons.location_on, color: Colors.red),
            ),
          )
          .toList();
    }

    getLatLongPoints() {
      return wayPointsInfo
          .map((point) => point.location)
          .toList();
    }

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: LatLng(16.8409, 96.1735),
        initialZoom: 15,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'dev.orion.track-my-vehicle',
        ),

        // polyline layer
        PolylineLayer(
          polylines: [
            Polyline(
              points: getLatLongPoints(),
              color: Colors.blue,
              strokeWidth: 3,
            ),
          ],
        ),

        // points layer
        // MarkerLayer(markers: getMaker(), rotate: true),

        // marker layer with popup
        PopupMarkerLayer(
          options: PopupMarkerLayerOptions(
            markers: getMaker(),
            popupDisplayOptions: PopupDisplayOptions(
              builder: (context, maker) {
                final passengerData = wayPointsInfo.firstWhere((info) => info.location == maker.point);
                return Card(
                  child: Padding(padding: .all(10),child: Text(passengerData.passengerInfo.name),),
                );
;              },
            ),
          ),
        ),

        CurrentLocationLayer(
          positionStream: const LocationMarkerDataStreamFactory()
              .fromGeolocatorPositionStream(),
          alignPositionOnUpdate: AlignOnUpdate.always,
          style: LocationMarkerStyle(
            marker: DefaultLocationMarker(
              child: Icon(Icons.location_pin, color: Colors.white),
            ),
            markerSize: Size(35, 35),
            markerDirection: MarkerDirection.heading,
          ),
        ),
      ],
    );
  }
}
