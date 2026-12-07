
import 'package:flutter/material.dart';
import '../../controllers/passenger/passenger_home_controller.dart';
import 'package:get/get.dart';

class MyTripsScreen extends StatelessWidget {
  MyTripsScreen({super.key});

  final controller = Get.find<PassengerHomeController>();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.confirmation_number_outlined,
              size: 56,
              color: colors.secondary,
            ),

            const SizedBox(height: 16),

            Text(
              'No trips planned yet',
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Choose a route and stops to plan your journey.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.65),
              ),
            ),

            const SizedBox(height: 18),

            ElevatedButton(
              onPressed: controller.openExploreRoutes,
              child: const Text('Explore Routes'),
            ),
          ],
        ),
      ),
    );
  }
}
