import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/passenger/passenger_home_controller.dart';
import '../../controllers/passenger/explore_routes_controller.dart';
import 'explore_routes_screen.dart';
import 'profile_screen.dart';

class PassengerHomeScreen extends StatefulWidget {
  const PassengerHomeScreen({super.key});

  @override
  State<PassengerHomeScreen> createState() => _PassengerHomeScreenState();
}

class _PassengerHomeScreenState extends State<PassengerHomeScreen> {
  final controller = Get.put(PassengerHomeController());
  final themeController = Get.find<ThemeController>();
  final exploreRoutesController = Get.put(ExploreRoutesController());

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // App Bar
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.darkBackgroundStart
            : AppColors.lightBackgroundStart,
        centerTitle: true,

        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.directions_bus_filled),
            SizedBox(width: 8),
            Text('PSB Go'),
          ],
        ),

        actions: [
          Obx(
            () => IconButton(
              onPressed: themeController.toggleTheme,
              icon: Icon(
                themeController.isDarkMode.value
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
              ),
            ),
          ),
        ],
      ),

      // Body
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [AppColors.darkBackgroundStart, AppColors.darkBackgroundEnd]
                : [
                    AppColors.lightBackgroundStart,
                    AppColors.lightBackgroundEnd,
                  ],
          ),
        ),

        child: SafeArea(
          child: Obx(
            () => IndexedStack(
              index: controller.selectedIndex.value,
              children: [
                _buildHome(colors),
                const ExploreRoutesScreen(),
                _buildMyTrips(colors),
                const ProfileScreen(),
              ],
            ),
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor: colors.surface,
          selectedItemColor: colors.secondary,
          unselectedItemColor: colors.onSurface.withOpacity(0.6),

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.confirmation_number_outlined),
              label: 'My Trips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // Home Screen
  Widget _buildHome(ColorScheme colors) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => Text(
              'Hello, ${controller.userName.value} 👋',
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Where do you want to go?',
            style: TextStyle(color: colors.onSurface.withOpacity(0.7)),
          ),

          const SizedBox(height: 20),

          // Search
          TextField(
            readOnly: true,
            onTap: controller.openExploreRoutes,
            decoration: InputDecoration(
              hintText: 'Search routes...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: colors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 20),

          _buildHero(),

          const SizedBox(height: 24),

          // Action Cards
          Row(
            children: [
              _buildActionCard(
                colors,
                Icons.directions_bus_outlined,
                'Explore Routes',
                controller.openExploreRoutes,
              ),

              const SizedBox(width: 14),

              _buildActionCard(
                colors,
                Icons.campaign_outlined,
                'Announcements',
                controller.openAnnouncements,
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              _buildActionCard(
                colors,
                Icons.map_outlined,
                'Live Map',
                controller.openLiveMap,
              ),

              const SizedBox(width: 14),

              _buildActionCard(
                colors,
                Icons.more_horiz,
                'More',
                controller.showMoreMessage,
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Routes Heading
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Routes',
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              TextButton(
                onPressed: controller.openExploreRoutes,
                child: const Text('View all'),
              ),
            ],
          ),

          _buildRoutes(colors),
        ],
      ),
    );
  }

  // Display Routes
  Widget _buildRoutes(ColorScheme colors) {
    return Obx(() {
      final routes = exploreRoutesController.routes.take(3).toList();

      if (exploreRoutesController.isLoading.value && routes.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      if (routes.isEmpty) {
        return Text(
          exploreRoutesController.errorMessage.value.isEmpty
              ? 'No routes available.'
              : exploreRoutesController.errorMessage.value,
          style: TextStyle(color: colors.onSurface),
        );
      }

      return Column(
        children: routes.map((route) {
          return Card(
            color: colors.surface,
            child: ListTile(
              leading: Icon(
                Icons.directions_bus_outlined,
                color: colors.secondary,
              ),
              title: Text(route.name),
              subtitle: Text(
                route.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: controller.openExploreRoutes,
            ),
          );
        }).toList(),
      );
    });
  }

  // Hero Section
  Widget _buildHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.brandTeal, AppColors.brandGreen],
        ),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Explore Karachi with PSB Go',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                ElevatedButton(
                  onPressed: controller.openExploreRoutes,
                  child: const Text('Explore Routes'),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.directions_bus_filled,
            color: Colors.white,
            size: 58,
          ),
        ],
      ),
    );
  }

  // Action Card
  Widget _buildActionCard(
    ColorScheme colors,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 120,

          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: colors.secondary, size: 28),

              const SizedBox(height: 10),

              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // My Trips
  Widget _buildMyTrips(ColorScheme colors) {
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
              style: TextStyle(color: colors.onSurface.withOpacity(0.65)),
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
