import 'package:latlong2/latlong.dart';
import 'package:psb_go/models/map_model.dart';

class RouteMapDummyData {
  static final Map<String, RouteMapModel> routes = {
    'R1': RouteMapModel(
      routeCode: 'R1',
      startPoint: 'Khokharapar 04',
      endPoint: 'Dockyard',
      points: [
        LatLng(24.8800, 67.1800),
        LatLng(24.8750, 67.1500),
        LatLng(24.8700, 67.1200),
        LatLng(24.8650, 67.0900),
        LatLng(24.8600, 67.0600),
        LatLng(24.8550, 67.0300),
        LatLng(24.8500, 67.0100),
      ],
      stopPoints: [
        LatLng(24.8750, 67.1500),
        LatLng(24.8700, 67.1200),
        LatLng(24.8650, 67.0900),
        LatLng(24.8600, 67.0600),
      ],
    ),

    'R2': RouteMapModel(
      routeCode: 'R2',
      startPoint: 'North Karachi',
      endPoint: 'Korangi Crossing',
      points: [
        LatLng(24.9800, 67.0600),
        LatLng(24.9500, 67.0700),
        LatLng(24.9200, 67.0800),
        LatLng(24.8900, 67.0900),
        LatLng(24.8600, 67.1000),
      ],
      stopPoints: [
        LatLng(24.9500, 67.0700),
        LatLng(24.9200, 67.0800),
        LatLng(24.8900, 67.0900),
      ],
    ),
  };

  static RouteMapModel? getRoute(String routeCode) {
    return routes[routeCode];
  }
}