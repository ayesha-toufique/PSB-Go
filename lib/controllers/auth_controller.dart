
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/auth_service.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  final selectedRole = 'passenger'.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void selectRole(String role) {
    selectedRole.value = role;
  }

  // SIGNUP
  Future<void> signup({
    required String name,
    required String email,
    required String password,
    String? cnic,
    String? licenseNo,
  }) async {
    try {
      isLoading.value = true;

      final result = await _authService.register(
        name: name,
        email: email,
        password: password,
        role: selectedRole.value,
        cnic: cnic,
        licenseNo: licenseNo,
      );

      Get.snackbar(
        'Success',
        result['message']?.toString() ??
            'Account created successfully',
      );

      // Both driver and passenger go to login
      Get.offAllNamed(AppRoutes.login);

    } catch (e) {
      Get.snackbar(
        'Registration Error',
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // LOGIN
  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final result = await _authService.login(
        email: email,
        password: password,
      );

      final user = Map<String, dynamic>.from(
        result['user'] as Map,
      );

      final role = user['role']?.toString() ?? '';

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(
        'userName',
        user['name']?.toString() ?? 'User',
      );

      await prefs.setString('userRole', role);

      Get.snackbar(
        'Success',
        result['message']?.toString() ?? 'Login successful',
      );

      // DRIVER LOGIN
      if (role == 'driver') {
        Get.offAllNamed(AppRoutes.driverHome);
      }

      // PASSENGER LOGIN
      else if (role == 'passenger') {
        Get.offAllNamed(AppRoutes.passengerHome);
      }

      // OTHER ROLES
      else {
        Get.snackbar(
          'Access Denied',
          'This account role is not supported.',
        );
      }

    } catch (e) {
      Get.snackbar(
        'Login Error',
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
