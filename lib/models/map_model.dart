import 'package:latlong2/latlong.dart';

class RouteMapModel {
  final String routeCode;
  final String startPoint;
  final String endPoint;

  // Complete route ki coordinates
  final List<LatLng> points;

  // Stops ki coordinates
  final List<LatLng> stopPoints;

  RouteMapModel({
    required this.routeCode,
    required this.startPoint,
    required this.endPoint,
    required this.points,
    required this.stopPoints,
  });
}