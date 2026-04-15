import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:track_my_vehicle_driver/constant/AppApiData.dart';
import 'package:track_my_vehicle_driver/data/client/config/stomp_client_config.dart';
import 'package:track_my_vehicle_driver/data/model/passenger_info.dart';
import 'package:track_my_vehicle_driver/data/model/way_points_info.dart';

class WayPointsClient {
  WayPointsClient._();

  static WayPointsClient? _instance;

  factory WayPointsClient.instance() => _instance ?? WayPointsClient._();

  List<WayPointsInfo> fetchPointsByWay() {
    // mock data
    return [
      WayPointsInfo(
        location: LatLng(16.834385866880744, 96.11670362818661),
        passengerInfo: PassengerInfo(name: 'Orion', phone: '09953855461'),
      ),
      WayPointsInfo(
        location: LatLng(16.82949667281652, 96.12186459240944),
        passengerInfo: PassengerInfo(name: 'Sam', phone: '09953855461'),
      ),
      WayPointsInfo(
        location: LatLng(16.824167146350625, 96.12493698434588),
        passengerInfo: PassengerInfo(name: 'Jhon', phone: '09953855461'),
      ),
      WayPointsInfo(
        location: LatLng(16.826541920417892, 96.13838651380937),
        passengerInfo: PassengerInfo(name: 'Lesa', phone: '09953855461'),
      ),
    ];
  }

  // void sendLocationUpdate(String wayId) {
  //   StompClientConfig.instance().connect((frame) {
  //     Geolocator.getPositionStream().listen((position) {
  //       StompClientConfig.instance().client.send(
  //         destination: AppApiData.LOCATION_UPDATE_URL,
  //         body: jsonEncode(
  //           LocationUpdate(
  //             wayId: wayId,
  //             lat: position.latitude,
  //             lng: position.longitude,
  //           ).toJson(),
  //         ),
  //       );
  //     });
  //   });
  // }

  void sendLocationUpdate(String wayId) {
    StompClientConfig.instance().connect((frame) {
      debugPrint('Connected to STOMP! Starting Geolocator stream...');

      Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 1, // Send every 5 meters
        ),
      ).listen((position) {
        final config = StompClientConfig.instance();
        debugPrint('Checking connection: ${config.connected}');

        if (config.connected && config.client.connected) { // Double check
          debugPrint("sending data to ${AppApiData.LOCATION_UPDATE_URL}");
          config.client.send(
            destination: AppApiData.LOCATION_UPDATE_URL,
            body: jsonEncode({
              'wayId': wayId,
              'lat': position.latitude,
              'lng': position.longitude,
            }),
          );
        } else {
          debugPrint("Still not send. Library connected: ${config.client.connected}");
        }
      });
    });
  }
}
