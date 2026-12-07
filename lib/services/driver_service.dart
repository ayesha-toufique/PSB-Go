
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/bus_model.dart';
import '../models/route_model.dart';
import 'auth_service.dart';

class DriverService {
  final String baseUrl = AuthService.baseUrl;
  final AuthService _authService = AuthService();

  // Common headers with login token
  Future<Map<String, String>> _headers() async {
    final token = await _authService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Session expired. Please login again.');
    }

    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // Decode and check backend response
  Map<String, dynamic> _decode(http.Response response) {
    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (_) {
      throw Exception('Invalid response received from server.');
    }

    if (decoded is! Map) {
      throw Exception('Invalid server response.');
    }

    final data = Map<String, dynamic>.from(decoded);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        data['message']?.toString() ?? 'Something went wrong.',
      );
    }

    return data;
  }

  // 1. Get buses assigned to logged-in driver
  Future<List<BusModel>> getMyBuses() async {
    final response = await http.get(
      Uri.parse('$baseUrl/driver/my-buses'),
      headers: await _headers(),
    );

    final data = _decode(response);
    final buses = data['buses'];

    if (buses is! List) {
      return [];
    }

    return buses
<<<<<<< HEAD
        .whereType<Map>()
        .map(
          (bus) => BusModel.fromJson(
            Map<String, dynamic>.from(bus),
=======
        .map(
          (item) => BusModel.fromJson(
            Map<String, dynamic>.from(item),
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
          ),
        )
        .toList();
  }

  // 2. Get routes from backend
  Future<List<RouteModel>> getRoutes() async {
    final response = await http.get(
      Uri.parse('$baseUrl/routes'),
      headers: await _headers(),
    );

    final data = _decode(response);
    final routes = data['routes'];

    if (routes is! List) {
      return [];
    }

    return routes
<<<<<<< HEAD
        .whereType<Map>()
        .map(
          (route) => RouteModel.fromJson(
            Map<String, dynamic>.from(route),
=======
        .map(
          (item) => RouteModel.fromJson(
            Map<String, dynamic>.from(item),
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
          ),
        )
        .toList();
  }

  // 3. Get driver's active journey
  Future<Map<String, dynamic>?> getActiveTrip() async {
    final response = await http.get(
      Uri.parse('$baseUrl/driver/active-trip'),
      headers: await _headers(),
    );

    final data = _decode(response);
    final trip = data['trip'];

    if (trip == null) {
      return null;
    }

    if (trip is! Map) {
      throw Exception('Invalid journey information received.');
    }

    return Map<String, dynamic>.from(trip);
  }

  // 4. Start journey
  Future<Map<String, dynamic>> startJourney({
    required String busId,
    required String routeId,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/driver/start-journey'),
      headers: await _headers(),
      body: jsonEncode({
        'busId': busId,
        'routeId': routeId,
      }),
    );

    final data = _decode(response);
    final trip = data['trip'];

    if (trip is! Map) {
      throw Exception('Journey could not be started.');
    }

    return Map<String, dynamic>.from(trip);
  }

  // 5. End journey
  Future<void> endJourney(String tripId) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/driver/end-journey/$tripId'),
      headers: await _headers(),
    );

    _decode(response);
  }

  // 6. Update journey operational status
  Future<void> updateJourneyStatus({
    required String tripId,
    required String status,
  }) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/driver/journey-status/$tripId'),
      headers: await _headers(),
      body: jsonEncode({
        'status': status,
      }),
    );

    _decode(response);
  }
}
