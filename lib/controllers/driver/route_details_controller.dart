
<<<<<<< HEAD
import 'package:get/get.dart';

import '../../models/route_model.dart';
=======
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';

import 'package:psb_go/models/route_model.dart';
import 'package:psb_go/routes/app_routes.dart';
import 'package:psb_go/data/map_dummy_data.dart';
import 'package:psb_go/models/map_model.dart';
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae

class RouteDetailsController extends GetxController {
  final String routeCode;
  final RouteModel route;

  RouteDetailsController({
    required this.routeCode,
    required this.route,
  });

<<<<<<< HEAD
  // Starting stop of the route
=======
  // Map controller
final MapController mapController = MapController();

// Initial zoom
double mapZoom = 13;

// Selected route ka map data
RouteMapModel? get routeMap {
  return RouteMapDummyData.getRoute(routeCode);
}

// Zoom in
void zoomIn() {
  if (mapZoom < 18) {
    mapZoom++;
    mapController.move(
      mapController.camera.center,
      mapZoom,
    );
  }
}

// Zoom out
void zoomOut() {
  if (mapZoom > 5) {
    mapZoom--;
    mapController.move(
      mapController.camera.center,
      mapZoom,
    );
  }
}
  // Temporary hardcoded distance
  // Backend connect hone par yahan se remove kar dena
  final Map<String, String> routeDistances = {
    'R1': '31 KM',
    'R2': '31 KM',
    'R3': '32 KM',
    'R4': '26 KM',
    'R5': '28.2 KM',
    'R6': '29.6 KM',
    'R7': 'Not available',
    'R8': '17 KM',
    'R9': '48 KM',
    'R10': '30 KM',
    'R11': '21 KM',
    'R12': '36 KM',
    'R13': '19 KM',
    'R14': '29 KM',
    'EV1': '41 KM',
    'EV2': '44 KM',
    'EV3': '23 KM',
    'EV4': '58 KM',
    'EV5': '48 KM',
    'DD01': '24 KM',
  };

  // Starting stop
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
  String get startPoint {
    if (route.stops.isEmpty) {
      return 'Not available';
    }

    return route.stops.first.name;
  }

  // Last stop of the route
  String get endPoint {
    if (route.stops.isEmpty) {
      return 'Not available';
    }

    return route.stops.last.name;
  }

  // Total stops on this route
  int get totalStops => route.stops.length;

  // Distance is not included in the current RouteModel
  String get distance => 'Not provided by backend';

  // Route description
  String get description => route.description;

  // Route stops
  List<RouteStop> get stops => route.stops;
}
