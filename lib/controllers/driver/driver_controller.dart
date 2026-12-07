
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/bus_model.dart';
import '../../models/route_model.dart';

class DriverController extends GetxController {
  // Dummy buses
  final buses = <BusModel>[].obs;
  final routes = <RouteModel>[].obs;

  final selectedBus = Rxn<BusModel>();
  final selectedRoute = Rxn<RouteModel>();

  final activeTrip = Rxn<Map<String, dynamic>>();

  final isLoading = false.obs;
  final isStartingJourney = false.obs;
  final isEndingJourney = false.obs;
  final isUpdatingStatus = false.obs;

  final driverName = 'Driver'.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadDriverData();
    loadDriverName();
  }

  Future<void> loadDriverName() async {
    final prefs = await SharedPreferences.getInstance();
    driverName.value = prefs.getString('userName') ?? 'Driver';
  }

  // Dummy data for frontend demonstration
  Future<void> loadDriverData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      routes.assignAll([
        RouteModel(
          id: 'route_r1',
          name: 'R1',
          description: 'Main City Route',
          stops: [
            RouteStop(id: 's1', name: 'Malir', order: 1),
            RouteStop(id: 's2', name: 'Airport', order: 2),
            RouteStop(id: 's3', name: 'Shahrah-e-Faisal', order: 3),
            RouteStop(id: 's4', name: 'Saddar', order: 4),
          ],
        ),
        RouteModel(
          id: 'route_r2',
          name: 'R2',
          description: 'University Route',
          stops: [
            RouteStop(id: 's5', name: 'Gulshan', order: 1),
            RouteStop(id: 's6', name: 'Johar', order: 2),
            RouteStop(id: 's7', name: 'NIPA', order: 3),
            RouteStop(id: 's8', name: 'University Road', order: 4),
          ],
        ),
        RouteModel(
          id: 'route_ev1',
          name: 'EV1',
          description: 'Electric Bus Route',
          stops: [
            RouteStop(id: 's9', name: 'Clifton', order: 1),
            RouteStop(id: 's10', name: 'Boat Basin', order: 2),
            RouteStop(id: 's11', name: 'Zainab Market', order: 3),
            RouteStop(id: 's12', name: 'Tower', order: 4),
          ],
        ),
      ]);

      buses.assignAll([
        BusModel(
          id: 'bus_r1',
          registrationNumber: 'R1-BUS-01',
          capacity: 40,
          isActive: true,
          currentRouteId: 'route_r1',
          currentRouteName: 'R1',
        ),
        BusModel(
          id: 'bus_r2',
          registrationNumber: 'R2-BUS-02',
          capacity: 35,
          isActive: true,
          currentRouteId: 'route_r2',
          currentRouteName: 'R2',
        ),
        BusModel(
          id: 'bus_ev1',
          registrationNumber: 'EV1-BUS-03',
          capacity: 30,
          isActive: true,
          currentRouteId: 'route_ev1',
          currentRouteName: 'EV1',
        ),
      ]);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
<<<<<<< HEAD

  RouteModel? routeForBus(BusModel bus) {
    if (bus.currentRouteId == null) return null;

    for (final route in routes) {
      if (route.id == bus.currentRouteId) {
        return route;
      }
    }

    return null;
  }

=======
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
  void selectBus(BusModel bus) {
    selectedBus.value = bus;
    selectedRoute.value = routeForBus(bus);
  }

  void selectRoute(RouteModel route) {
    selectedRoute.value = route;
  }

  // Start demo journey
  Future<bool> startJourney() async {
    if (selectedBus.value == null ||
        selectedRoute.value == null) {
      Get.snackbar('Selection Required', 'Please select a bus and route.');
      return false;
    }

    try {
      isStartingJourney.value = true;

      final bus = selectedBus.value!;
      final route = selectedRoute.value!;

      activeTrip.value = {
        '_id': 'demo_trip_001',
        'bus': {
          '_id': bus.id,
          'registrationNumber': bus.registrationNumber,
          'capacity': bus.capacity,
        },
        'route': {
          '_id': route.id,
          'name': route.name,
          'description': route.description,
        },
        'status': 'ongoing',
        'startedAt': DateTime.now().toIso8601String(),
      };

      Get.snackbar('Success', 'Your demo journey has started.');
      return true;
    } finally {
      isStartingJourney.value = false;
    }
  }

  // Update demo journey status
  Future<bool> updateJourneyStatus(String status) async {
    if (activeTrip.value == null) {
      Get.snackbar('No Active Journey', 'Start a journey first.');
      return false;
    }

    try {
      isUpdatingStatus.value = true;

      final updatedTrip = Map<String, dynamic>.from(activeTrip.value!);
      updatedTrip['status'] = status;
      activeTrip.value = updatedTrip;

      Get.snackbar('Status Updated', 'Journey status: $status');
      return true;
    } finally {
      isUpdatingStatus.value = false;
    }
  }

  // End demo journey
  Future<bool> endJourney() async {
    if (activeTrip.value == null) {
      Get.snackbar('Error', 'No active journey found.');
      return false;
    }

    try {
      isEndingJourney.value = true;

      activeTrip.value = null;
      selectedBus.value = null;
      selectedRoute.value = null;

      Get.snackbar('Journey Ended', 'Your demo journey has been completed.');
      return true;
    } finally {
      isEndingJourney.value = false;
    }
  }
}
