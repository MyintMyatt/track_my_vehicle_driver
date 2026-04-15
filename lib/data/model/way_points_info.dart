import 'package:latlong2/latlong.dart';
import 'package:track_my_vehicle_driver/data/model/passenger_info.dart';

class WayPointsInfo {
  LatLng location;
  PassengerInfo passengerInfo;

  WayPointsInfo({required this.location, required this.passengerInfo});
}