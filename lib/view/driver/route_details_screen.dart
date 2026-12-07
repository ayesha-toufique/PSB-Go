
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:psb_go/routes/app_routes.dart';

import '../../controllers/driver/route_details_controller.dart';
import '../../controllers/driver/driver_controller.dart';

class RouteDetailsScreen extends GetView<RouteDetailsController> {
  final String routeCode;

  const RouteDetailsScreen({
    super.key,
    required this.routeCode,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final driverController = Get.find<DriverController>();

    return Scaffold(
      backgroundColor: colors.surface,

      appBar: AppBar(
        title: const Text(
          'Route Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Selected bus
              Obx(() {
                final bus = driverController.selectedBus.value;

                return _infoCard(
                  context,
                  icon: Icons.directions_bus,
                  title: 'Assigned Bus',
                  value: bus?.registrationNumber ?? 'Not available',
                );
              }),

              const SizedBox(height: 15),

              // Route name
              _infoCard(
                context,
                icon: Icons.route,
                title: 'Route',
                value: controller.route.name,
              ),

              const SizedBox(height: 15),

              // Route description
              _infoCard(
                context,
                icon: Icons.info_outline,
                title: 'Description',
                value: controller.description.isEmpty
                    ? 'No description available'
                    : controller.description,
              ),

              const SizedBox(height: 25),

              Text(
                'Route Overview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      context,
                      'Starting Point',
                      controller.startPoint,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _summaryCard(
                      context,
                      'Destination',
                      controller.endPoint,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                'Route Stops (${controller.totalStops})',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),

              const SizedBox(height: 15),

              if (controller.stops.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Text(
                    'No stops available for this route.',
                    textAlign: TextAlign.center,
                  ),
                )
              else
                ...controller.stops.map(
                  (stop) => _stopTile(
                    context,
                    stop.name,
                    stop.order,
                    stop == controller.stops.first,
                    stop == controller.stops.last,
                  ),
                ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      // Continue button
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                Get.toNamed(
                  AppRoutes.journeyStart,
                  arguments: {
                    'routeCode': controller.route.name,
                    'startLocation': controller.startPoint,
                    'endLocation': controller.endPoint,
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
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
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: colors.primary),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(
    BuildContext context,
    String title,
    String value,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _stopTile(
    BuildContext context,
    String name,
    int order,
    bool isFirst,
    bool isLast,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: colors.primary,
            child: Icon(
              isFirst
                  ? Icons.play_arrow
                  : isLast
                      ? Icons.flag
                      : Icons.location_on,
              color: colors.onPrimary,
              size: 19,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: colors.onSurface,
              ),
            ),
          ),
          Text(
            'Stop $order',
            style: TextStyle(
              fontSize: 12,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
