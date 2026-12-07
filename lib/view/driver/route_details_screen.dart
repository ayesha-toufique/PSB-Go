import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:psb_go/controllers/driver/route_details_controller.dart';

class RouteDetailsScreen extends GetView<RouteDetailsController> {
  final String routeCode;

  final WidgetBuilder? nextScreenBuilder;

  const RouteDetailsScreen({
    super.key,
    required this.routeCode,
    this.nextScreenBuilder,
  });

  static const Color darkBlue = Color(0xFF0B3558);
  static const Color primaryColor = Color(0xFF00B995);
  static const Color backgroundColor = Color(0xFFEAF8FC);

  @override
  Widget build(BuildContext context) {
    final c = controller;

    final routeMap = c.routeMap;

    return Scaffold(
      backgroundColor: backgroundColor,

      // Bottom buttons
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            22,
            12,
            22,
            20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // View Live Tracking
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: c.openLiveTracking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                  ),
                  child: const Text(
                    'View Live Tracking',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Continue
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    c.continueToNext(
                      context,
                      nextScreenBuilder,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: darkBlue,
                    side: const BorderSide(
                      color: primaryColor,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.arrow_forward,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 12,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: c.goBack,
                    icon: const Icon(
                      Icons.arrow_back,
                      color: darkBlue,
                    ),
                  ),

                  const Expanded(
                    child: Text(
                      'Route Details',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: darkBlue,
                      ),
                    ),
                  ),

                  const SizedBox(width: 48),
                ],
              ),
            ),

            // Route details content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                child: Column(
                  children: [
                    // Selected route card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE4F6FF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.directions_bus_outlined,
                              color: Color(0xFF00A6B5),
                              size: 30,
                            ),
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Route ${c.routeCode}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: darkBlue,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  '${c.startPoint} → ${c.endPoint}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: darkBlue,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Icon(
                            Icons.chevron_right,
                            color: primaryColor,
                            size: 27,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Distance and stops
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoCard(
                            title: 'Total Distance',
                            value: c.distance,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _buildInfoCard(
                            title: 'Total Stops',
                            value: c.totalStops.toString(),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Route map
                    _buildRouteMap(c),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Route map
  Widget _buildRouteMap(
    RouteDetailsController c,
  ) {
    final routeMap = c.routeMap;

    if (routeMap == null || routeMap.points.isEmpty) {
      return Container(
        height: 180,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFDCEBF0),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Text(
          'Route map not available',
          style: TextStyle(
            color: darkBlue,
          ),
        ),
      );
    }

    return Container(
      height: 180,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        children: [
          FlutterMap(
            mapController: c.mapController,
            options: MapOptions(
              initialCenter: routeMap.points.first,
              initialZoom: c.mapZoom,
              minZoom: 5,
              maxZoom: 18,
            ),
            children: [
              // OpenStreetMap
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.psb_go',
              ),

              // Route line
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: routeMap.points,
                    strokeWidth: 4,
                    color: primaryColor,
                  ),
                ],
              ),

              // Route markers
              MarkerLayer(
                markers: [
                  // Start marker
                  Marker(
                    point: routeMap.points.first,
                    width: 35,
                    height: 35,
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.green,
                      size: 32,
                    ),
                  ),

                  // End marker
                  Marker(
                    point: routeMap.points.last,
                    width: 35,
                    height: 35,
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 32,
                    ),
                  ),

                  // Bus stops
                  ...routeMap.stopPoints.map(
                    (point) => Marker(
                      point: point,
                      width: 18,
                      height: 18,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: primaryColor,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Map attribution
              const RichAttributionWidget(
                attributions: [
                  TextSourceAttribution(
                    'OpenStreetMap contributors',
                  ),
                ],
              ),
            ],
          ),

          // Zoom buttons
          Positioned(
            right: 8,
            top: 8,
            child: Column(
              children: [
                _mapZoomButton(
                  icon: Icons.add,
                  onTap: c.zoomIn,
                ),

                const SizedBox(height: 6),

                _mapZoomButton(
                  icon: Icons.remove,
                  onTap: c.zoomOut,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Zoom button
  Widget _mapZoomButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          height: 34,
          width: 34,
          child: Icon(
            icon,
            color: darkBlue,
            size: 22,
          ),
        ),
      ),
    );
  }

  // Information card
  Widget _buildInfoCard({
    required String title,
    required String value,
  }) {
    return Container(
      height: 105,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: darkBlue,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: darkBlue,
            ),
          ),
        ],
      ),
    );
  }
}