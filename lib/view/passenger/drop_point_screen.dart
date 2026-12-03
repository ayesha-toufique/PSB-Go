import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../models/route_model.dart';
import '../../routes/app_routes.dart';

class DropPointScreen extends StatefulWidget {
  const DropPointScreen({super.key});

  @override
  State<DropPointScreen> createState() => _DropPointScreenState();
}

class _DropPointScreenState extends State<DropPointScreen> {
  final TextEditingController searchController = TextEditingController();

  RouteModel? route;
  RouteStop? pickup;

  String searchQuery = '';

  @override
  void initState() {
    super.initState();

    final arguments = Get.arguments;
    if (arguments is Map) {
      if (arguments['route'] is RouteModel) {
        route = arguments['route'] as RouteModel;
      }
      if (arguments['pickup'] is RouteStop) {
        pickup = arguments['pickup'] as RouteStop;
      }
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedRoute = route;
    final selectedPickup = pickup;

    if (selectedRoute == null || selectedPickup == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Drop Point')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Choose a route and pickup point first.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final pickupIndex = selectedRoute.stops.indexWhere(
      (stop) => stop.id == selectedPickup.id,
    );

    final availableStops = selectedRoute.stops
        .skip(pickupIndex < 0 ? 0 : pickupIndex + 1)
        .where(
          (stop) => stop.name.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();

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
          'Drop Point',
          style: TextStyle(
            color: colors.onSurface,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
              child: Column(
                children: [
                  TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() => searchQuery = value);
                    },
                    decoration: InputDecoration(
                      hintText: 'Search drop point...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: colors.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Pickup: ${selectedPickup.name}',
                      style: TextStyle(
                        color: colors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: availableStops.isEmpty
                  ? const Center(
                      child: Text(
                        'No drop-off stops available after this pickup.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemCount: availableStops.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final stop = availableStops[index];

                        return Material(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              Get.toNamed(
                                AppRoutes.liveMap,
                                arguments: {
                                  'route': selectedRoute,
                                  'pickup': selectedPickup,
                                  'dropoff': stop,
                                },
                              );
                            },
                            child: Container(
                              height: 76,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.lightBorder,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    color: AppColors.brandRed,
                                    size: 25,
                                  ),
                                  const SizedBox(width: 18),
                                  Expanded(
                                    child: Text(
                                      stop.name,
                                      style: TextStyle(
                                        color: colors.onSurface,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 15,
                                    color: colors.onSurface.withOpacity(0.5),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
