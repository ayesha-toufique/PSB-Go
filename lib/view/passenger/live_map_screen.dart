import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import '../../constants/app_colors.dart';
import '../../models/route_model.dart';
import '../../controllers/passenger/favourite_controller.dart';
import '../../routes/app_routes.dart';

class LiveMapScreen extends StatelessWidget {
  const LiveMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final arguments = Get.arguments;
    if (arguments is! Map ||
        arguments['route'] is! RouteModel ||
        arguments['pickup'] is! RouteStop ||
        arguments['dropoff'] is! RouteStop) {
      return Scaffold(
        appBar: AppBar(title: const Text('Live Map')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Choose a route, pickup point and drop-off point to view your journey.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final route = arguments['route'] as RouteModel;
    final pickup = arguments['pickup'] as RouteStop;
    final dropoff = arguments['dropoff'] as RouteStop;
    final favouriteController = Get.find<FavouriteController>();
    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackgroundStart
          : AppColors.lightBackgroundEnd,
      appBar: AppBar(
        backgroundColor: colors.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: Get.back,
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: colors.onSurface),
        ),
        title: Text(
          'Live Map',
          style: TextStyle(
            color: colors.onSurface,
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Favourite Routes',
            onPressed: () {
              Get.toNamed(AppRoutes.favourites);
            },
            icon: Icon(Icons.favorite_rounded, color: AppColors.brandRed),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: Column(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF17334A)
                              : const Color(0xFFE5EEF0),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark
                                ? AppColors.darkBorder
                                : AppColors.lightBorder,
                          ),
                        ),
<<<<<<< Updated upstream
                        child:  FlutterMap(
    options: MapOptions(
      initialCenter: LatLng(51.509364, -0.128928), // Center the map over London, UK
      initialZoom: 9.2,
    ),
    children: [
      TileLayer( // Bring your own tiles
        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
        userAgentPackageName: 'msa.psb.go.com', // Add your app identifier
        // And many more recommended properties!
      ),

    ],
  ),
=======
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter: LatLng(24.8607, 67.0011),
                            initialZoom: 11,
                          ),
                          children: [
                            TileLayer(
                              // Bring your own tiles
                              urlTemplate:
                                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
                              userAgentPackageName:
                                  'msa.psb.go.com', // Add your app identifier
                              // And many more recommended properties!
                            ),
                            MarkerLayer(markers: []),
                          ],
                        ),
>>>>>>> Stashed changes
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isDark
                              ? AppColors.darkBorder
                              : AppColors.lightBorder,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            route.name,
                            style: TextStyle(
                              color: colors.onSurface,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _journeyPoint(
                            icon: Icons.trip_origin,
                            iconColor: AppColors.brandGreen,
                            label: 'Pickup Point',
                            value: pickup.name,
                            colors: colors,
                          ),
                          const SizedBox(height: 12),
                          _journeyPoint(
                            icon: Icons.location_on,
                            iconColor: AppColors.brandRed,
                            label: 'Drop-off Point',
                            value: dropoff.name,
                            colors: colors,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Four requested bottom features
            Container(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 18),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _bottomFeature(
                      icon: Icons.access_time_rounded,
                      title: 'ETA',
                      value: 'Unavailable',
                      colors: colors,
                      onTap: () => _showMessage(
                        'ETA',
                        'ETA will be available when live bus GPS is connected.',
                      ),
                    ),
                  ),
                  Expanded(
                    child: _bottomFeature(
                      icon: Icons.directions_bus_rounded,
                      title: 'Buses',
                      value: 'Unavailable',
                      colors: colors,
                      onTap: () => _showMessage(
                        'Buses',
                        'Live bus count will be connected to bus tracking data.',
                      ),
                    ),
                  ),
                  Expanded(
                    child: Obx(() {
                      final isSaved = favouriteController.isFavourite(route.id);

                      return _bottomFeature(
                        icon: isSaved
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        title: 'Favourite',
                        value: isSaved ? 'Saved' : 'Save route',
                        colors: colors,
                        onTap: () {
                          favouriteController.toggleFavourite(route);
                        },
                      );
                    }),
                  ),
                  Expanded(
                    child: _bottomFeature(
                      icon: Icons.people_outline_rounded,
                      title: 'Ride Share',
                      value: 'Connect',
                      colors: colors,
                      onTap: () => _showMessage(
                        'Ride Share',
                        'Ride sharing will be implemented next.',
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

  Widget _journeyPoint({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required ColorScheme colors,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 21),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: colors.onSurface.withOpacity(0.55),
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bottomFeature({
    required IconData icon,
    required String title,
    required String value,
    required ColorScheme colors,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.brandRed, size: 23),
            const SizedBox(height: 7),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.55),
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(14),
    );
  }
}
