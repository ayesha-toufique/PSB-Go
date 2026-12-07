import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:psb_go/widgets/route_card.dart';

import '../../constants/app_colors.dart';
import '../../controllers/passenger/explore_routes_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../routes/app_routes.dart';
import '../../widgets/custom_search_field.dart';

class ExploreRoutesScreen extends StatefulWidget {
  const ExploreRoutesScreen({super.key});

  @override
  State<ExploreRoutesScreen> createState() => _ExploreRoutesScreenState();
}

class _ExploreRoutesScreenState extends State<ExploreRoutesScreen> {
  final themeController = Get.find<ThemeController>();
  var routeController = Get.put(ExploreRoutesController());
  final searchController = TextEditingController();


  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [AppColors.darkBackgroundStart, AppColors.darkBackgroundEnd]
              : [AppColors.lightBackgroundStart, AppColors.lightBackgroundEnd],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 18, 8),
              child: Row(
                children: [
                  Expanded(
              child: Text(
                'Explore Routes',
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
                        ),

                ],
              ),
            ),
            


            Expanded(
              child: RefreshIndicator(
                onRefresh: routeController.refreshRoutes,
                color: colors.secondary,
                child: Obx(() {
                  if (routeController.isLoading.value &&
                      routeController.routes.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(
                          height: 250,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ],
                    );
                  }

                  if (routeController.errorMessage.value.isNotEmpty &&
                      routeController.routes.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: 300,
                          child: buildError(
                            colors,
                            routeController.errorMessage.value,
                          ),
                        ),
                      ],
                    );
                  }

                  if (routeController.filteredRoutes.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: 300,
                          child: buildEmptyState(colors),
                        ),
                      ],
                    );
                  }

                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
                    children: [
                      Text(
                        'Find your route',
                        style: TextStyle(
                          color: colors.onSurface,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Explore routes and discover stops across the city.',
                        style: TextStyle(
                          color: colors.onSurface.withOpacity(0.65),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 22),
                      CustomSearchField(
                        controller: searchController,
                        hintText: 'Search route, destination or stop',
                        onChanged: routeController.filterRoutes,
                        showClearButton: true,
                      ),
                      const SizedBox(height: 22),
                      buildRouteHeading(colors),
                      const SizedBox(height: 14),
                      ...routeController.filteredRoutes.map((route) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: RouteCard(
                          route: route,
                          onTap: () {
                            Get.toNamed(
                              AppRoutes.pickupPoint,
                              arguments: {'route': route},
                            );
                          },
                        ),
                        );
                      }),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRouteHeading(ColorScheme colors) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Available Routes',
          style: TextStyle(
            color: colors.onSurface,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        Obx(
          () => Text(
            '${routeController.filteredRoutes.length} routes',
            style: TextStyle(
              color: colors.secondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }



  Widget buildError(ColorScheme colors, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off_rounded, size: 48, color: colors.error),
            const SizedBox(height: 14),
            Text(
              'Could not load routes',
              style: TextStyle(
                color: colors.onSurface,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.6),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: routeController.fetchRoutes,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildEmptyState(ColorScheme colors) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.route_outlined, size: 55, color: colors.secondary),
            const SizedBox(height: 14),
            Text(
              'No routes found',
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              'Try another route name, destination or stop.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.6),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
