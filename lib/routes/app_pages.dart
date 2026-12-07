import 'package:get/get.dart';
import 'package:psb_go/view/driver/bus_selection_screen.dart';
<<<<<<< HEAD
import 'package:psb_go/view/driver/journey_start_screen.dart';
import 'package:psb_go/view/driver/live_tracking_screen.dart';
import 'package:psb_go/view/driver/status_update_screen.dart';
=======
import 'package:psb_go/view/driver/driver_home_screen.dart';
import 'package:psb_go/view/driver/journey_start_screen.dart';
import 'package:psb_go/view/driver/live_tracking_screen.dart';
import 'package:psb_go/view/driver/route_details_screen.dart';
import 'package:psb_go/view/driver/status_update_screen.dart';
import 'package:psb_go/view/login_screen.dart';
import 'package:psb_go/view/passenger/announcements_screen.dart';
import 'package:psb_go/view/passenger/drop_point_screen.dart';
import 'package:psb_go/view/passenger/explore_routes_screen.dart';
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
import 'package:psb_go/view/passenger/favourite_screen.dart';
import 'package:psb_go/view/passenger/live_map_screen.dart';
import 'package:psb_go/view/passenger/passenger_home_screen.dart';
import 'package:psb_go/view/passenger/pickup_point_screen.dart';
import 'package:psb_go/view/passenger/profile_screen.dart';
import 'package:psb_go/view/signup_screen.dart';
import 'package:psb_go/view/splash_screen.dart';

import 'app_routes.dart';
<<<<<<< HEAD
import '../view/splash_screen.dart';
import '../view/login_screen.dart';
import '../view/signup_screen.dart';
import '../view/passenger/passenger_home_screen.dart';
import '../view/passenger/pickup_point_screen.dart';
import '../view/passenger/drop_point_screen.dart';
import '../view/passenger/live_map_screen.dart';
import 'package:psb_go/view/driver/driver_home_screen.dart';
import 'package:psb_go/view/driver/driver_profile_screen.dart';
=======
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.signup, page: () => const SignupScreen()),
    GetPage(
      name: AppRoutes.passengerHome,
      page: () => const PassengerHomeScreen(),
    ),
    GetPage(name: AppRoutes.pickupPoint, page: () => const PickupPointScreen()),
    GetPage(name: AppRoutes.dropPoint, page: () => const DropPointScreen()),
    GetPage(name: AppRoutes.liveMap, page: () => const LiveMapScreen()),
    GetPage(name: AppRoutes.favourites, page: () => const FavouriteScreen()),
    GetPage(
<<<<<<< HEAD
  name: AppRoutes.driverHome,
  page: () => DriverHomeScreen(),
),
GetPage(
  name: AppRoutes.busSelection,
  page: () => BusSelectionScreen(),
),
    GetPage(
      name: AppRoutes.pickupPoint,
      page: () => const PickupPointScreen(),
=======
      name: AppRoutes.announcements,
      page: () => const AnnouncementsScreen(),
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
    ),
    GetPage(
      name: AppRoutes.exploreRoutes,
      page: () => const ExploreRoutesScreen(),
    ),
    GetPage(
      name: AppRoutes.passengerprofile,
      page: () => const ProfileScreen(),
    ),
    GetPage(name: AppRoutes.driverHome, page: () => DriverHomeScreen()),
    GetPage(
      name: AppRoutes.driverBusSelection,
      page: () => BusSelectionScreen(),
    ),
    GetPage(
      name: AppRoutes.busSelection,
      page: () => BusSelectionScreen(),
    ),
    GetPage(
      name: AppRoutes.routeDetails,
      page: () {
        final args = Get.arguments as Map<String, dynamic>? ?? {};
        return RouteDetailsScreen(routeCode: args['routeCode'] ?? 'R1');
      },
    ),
    GetPage(name: AppRoutes.LiveTracking, page: () => LiveTrackingScreen()),
    GetPage(
      name: AppRoutes.driverLiveTracking,
      page: () => LiveTrackingScreen(),
    ),
    GetPage(name: AppRoutes.StatusUpdate, page: () => StatusUpdateScreen()),
    GetPage(
      name: AppRoutes.journeyStart,
      page: () {
        final args = Get.arguments as Map<String, dynamic>? ?? {};
        return JourneyStartedScreen(
          routeCode: args['routeCode'] ?? '',
          startLocation: args['startLocation'] ?? '',
          endLocation: args['endLocation'] ?? '',
        );
      },
    ),
<<<<<<< HEAD
    GetPage(
      name: AppRoutes.liveTracking,
      page: () => const LiveTrackingScreen(),
    ),
    GetPage(
      name: AppRoutes.statusUpdate,
      page: () => const StatusUpdateScreen(),
    ),
    GetPage(
  name: AppRoutes.driverProfile,
  page: () => const DriverProfileScreen(),
),
=======
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
  ];
}
