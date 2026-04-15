class LocationUpdate{
  String wayId;
  double lat;
  double lng;

  LocationUpdate({required this.wayId, required this.lat, required this.lng});

  Map<String, dynamic> toJson(){
    return {
      'wayId' : wayId,
      'lat' : lat,
      'lng' : lng
    };
  }
}