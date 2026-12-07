
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../controllers/driver/driver_controller.dart';
import '../../routes/app_routes.dart';

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() =>
      _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final MapController mapController = MapController();

  final DriverController driverController =
      Get.find<DriverController>();

  // Karachi demo coordinates
  final LatLng busLocation = LatLng(24.8607, 67.0011);
  final LatLng pickupLocation = LatLng(24.8670, 67.0050);
  final LatLng destinationLocation = LatLng(24.8525, 67.0150);

  double currentZoom = 14;

  Future<void> endJourney() async {
    final success = await driverController.endJourney();

    if (success) {
      Get.offNamed(AppRoutes.driverHome);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF172B4D),
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        'Live Tracking',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF172B4D),
                        ),
                      ),
                    ),
                  ),

                  // Status Update button
                  TextButton.icon(
                    onPressed: () {
                      Get.toNamed(AppRoutes.statusUpdate);
                    },
                    icon: const Icon(
                      Icons.edit_location_alt,
                      size: 18,
                    ),
                    label: const Text(
                      'Status',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF078B70),
                    ),
                  ),
                ],
              ),
            ),

            // Map
            Expanded(
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter: busLocation,
                      initialZoom: currentZoom,
                      minZoom: 5,
                      maxZoom: 18,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.psb_go',
                      ),

                      // Route line
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: [
                              pickupLocation,
                              LatLng(24.8645, 67.0060),
                              busLocation,
                              LatLng(24.8570, 67.0090),
                              destinationLocation,
                            ],
                            strokeWidth: 5,
                            color: const Color(0xFF28A745),
                          ),
                        ],
                      ),

                      // Map markers
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: pickupLocation,
                            width: 50,
                            height: 50,
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 42,
                            ),
                          ),

                          Marker(
                            point: busLocation,
                            width: 55,
                            height: 55,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF2478E5),
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.directions_bus,
                                color: Color(0xFF2478E5),
                                size: 30,
                              ),
                            ),
                          ),

                          Marker(
                            point: destinationLocation,
                            width: 50,
                            height: 50,
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.green,
                              size: 42,
                            ),
                          ),
                        ],
                      ),

                      RichAttributionWidget(
                        attributions: [
                          TextSourceAttribution(
                            'OpenStreetMap contributors',
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Zoom buttons
                  Positioned(
                    right: 15,
                    top: 15,
                    child: Column(
                      children: [
                        FloatingActionButton.small(
                          heroTag: 'zoom_in',
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF172B4D),
                          onPressed: () {
                            currentZoom =
                                (currentZoom + 1).clamp(5.0, 18.0);

                            mapController.move(
                              mapController.camera.center,
                              currentZoom,
                            );
                          },
                          child: const Icon(Icons.add),
                        ),

                        const SizedBox(height: 10),

                        FloatingActionButton.small(
                          heroTag: 'zoom_out',
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF172B4D),
                          onPressed: () {
                            currentZoom =
                                (currentZoom - 1).clamp(5.0, 18.0);

                            mapController.move(
                              mapController.camera.center,
                              currentZoom,
                            );
                          },
                          child: const Icon(Icons.remove),
                        ),
                      ],
                    ),
                  ),

                  // Bus information and End Journey
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 15,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 48,
                                width: 48,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEAF2FF),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.directions_bus,
                                  color: Color(0xFF2478E5),
                                  size: 29,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Obx(() {
                                  final trip =
                                      driverController.activeTrip.value;

                                  final tripBus = trip?['bus'];

                                  final busName =
                                      tripBus is Map
                                          ? tripBus['registrationNumber']
                                                  ?.toString() ??
                                              'Bus'
                                          : driverController
                                                  .selectedBus
                                                  .value
                                                  ?.registrationNumber ??
                                              'Bus';

                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        busName,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF172B4D),
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      const Text(
                                        'Your bus is on the way',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE7F7EC),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      color: Color(0xFF28A745),
                                      size: 9,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'On Route',
                                      style: TextStyle(
                                        color: Color(0xFF218838),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // End Journey button
                          Obx(
                            () => SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton.icon(
                                onPressed:
                                    driverController.isEndingJourney.value
                                        ? null
                                        : endJourney,
                                icon: driverController.isEndingJourney.value
                                    ? const SizedBox(
                                        height: 18,
                                        width: 18,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.stop_circle_outlined),
                                label: const Text(
                                  'End Journey',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFFE53935),
                                  foregroundColor: Colors.white,
                                  disabledBackgroundColor:
                                      const Color(0xFFE57373),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
