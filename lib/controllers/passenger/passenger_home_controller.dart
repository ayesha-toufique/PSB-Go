import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../routes/app_routes.dart';

class PassengerHomeController extends GetxController {
  final selectedIndex = 0.obs;
  final userName = 'Passenger'.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserName();
  }

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    userName.value = prefs.getString('userName') ?? 'Passenger';
  }

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  void openExploreRoutes() {
    selectedIndex.value = 1;
  }

  void openAnnouncements() {
    Get.toNamed(AppRoutes.announcements);
  }

  void openLiveMap() {
    // A route and two stops are needed before the map can be shown.
    openExploreRoutes();
  }

  void showMoreMessage() {
    Get.snackbar('More', 'More passenger features will be added here.');
  }
}
