
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/driver/driver_controller.dart';
import '../../controllers/driver/route_details_controller.dart';
import '../../models/bus_model.dart';
import '../../routes/app_routes.dart';
import 'route_details_screen.dart';

class BusSelectionScreen extends StatelessWidget {
  BusSelectionScreen({super.key});

  final DriverController controller = Get.find<DriverController>();

  void openRouteDetails(BusModel bus) {
    controller.selectBus(bus);

    final route = controller.routeForBus(bus);

    if (route == null) {
      Get.snackbar(
        'Route Not Assigned',
        'No route has been assigned to this bus yet.',
      );
      return;
    }

    Get.to(
      () {
        Get.put(
          RouteDetailsController(
            routeCode: route.name,
            route: route,
          ),
        );

        return RouteDetailsScreen(
          routeCode: route.name,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: const Text(
          'Select Your Bus',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: colors.primary,
            ),
          );
        }

        if (controller.errorMessage.value.isNotEmpty &&
            controller.buses.isEmpty) {
          return _errorState(context);
        }

        if (controller.buses.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_bus_outlined,
                    size: 65,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'No buses assigned yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Please contact the administrator to assign a bus.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(18),
          itemCount: controller.buses.length,
          separatorBuilder: (_, __) =>
              const SizedBox(height: 13),
          itemBuilder: (context, index) {
            final bus = controller.buses[index];

            return _busCard(context, bus);
          },
        );
      }),
    );
  }

  Widget _busCard(BuildContext context, BusModel bus) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: bus.isActive
          ? () => openRouteDetails(bus)
          : null,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: colors.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: colors.primaryContainer,
              child: Icon(
                Icons.directions_bus,
                color: colors.onPrimaryContainer,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bus.registrationNumber,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Capacity: ${bus.capacity} passengers',
                    style: TextStyle(
                      fontSize: 13,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    bus.isActive ? 'Active' : 'Inactive',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: bus.isActive
                          ? Colors.green
                          : colors.error,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              bus.isActive
                  ? Icons.arrow_forward_ios
                  : Icons.lock_outline,
              color: colors.primary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorState(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_off,
              size: 50,
            ),
            const SizedBox(height: 15),
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: controller.loadDriverData,
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}
