import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/driver/driver_controller.dart';
import '../../routes/app_routes.dart';

class DriverHomeScreen extends StatelessWidget {
  DriverHomeScreen({super.key});

  final DriverController controller = Get.find<DriverController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Obx(
          () => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.directions_bus,
                      size: 30,
                      color: AppColors.brandTeal,
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'PSB-Go',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lightPrimaryText,
                      ),
                    ),
                    const Spacer(),

                    // Driver Profile Button
                    IconButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.driverProfile);
                      },
                      icon: const Icon(
                        Icons.person_outline_rounded,
                        color: AppColors.lightPrimaryText,
                        size: 28,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                Text(
                  'Hello, ${controller.driverName.value} 👋',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: AppColors.lightPrimaryText,
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 250,
                  child: Image.asset(
                    'assets/images/psb_bus_crop.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(
                          Icons.directions_bus,
                          size: 150,
                          color: AppColors.brandTeal,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text(
                    'Your Journey Starts Here!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.lightPrimaryText,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Select your assigned bus to view your route and duty details.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.5,
                    color: AppColors.lightSecondaryText,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD0F3EB),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Row(
                    children: [
                      CircleAvatar(
                        radius: 27,
                        backgroundColor: AppColors.brandTeal,
                        child: Icon(
                          Icons.info,
                          color: AppColors.white,
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Before you start',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.lightPrimaryText,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Please select your assigned bus to continue.',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.4,
                                color: AppColors.lightPrimaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                if (controller.errorMessage.value.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      controller.errorMessage.value,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                // Select Your Bus Button
                SizedBox(
                  width: double.infinity,
                  height: 65,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () {
                            Get.toNamed(AppRoutes.busSelection);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brandTeal,
                      foregroundColor: AppColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(45),
                      ),
                    ),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(
                            color: AppColors.white,
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Select Your Bus',
                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 15),
                              Icon(Icons.arrow_forward, size: 27),
                            ],
                          ),
                  ),
                ),

                const SizedBox(height: 15),

                // Status Update Button
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Get.toNamed(AppRoutes.statusUpdate);
                    },
                    icon: const Icon(Icons.edit_note_rounded),
                    label: const Text(
                      'Status Update',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.brandTeal,
                      side: const BorderSide(
                        color: AppColors.brandTeal,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(45),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}