
import 'package:get/get.dart';

import '../../models/route_model.dart';

class RouteDetailsController extends GetxController {
  final String routeCode;
  final RouteModel route;

  RouteDetailsController({
    required this.routeCode,
    required this.route,
  });

  // Starting stop of the route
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
