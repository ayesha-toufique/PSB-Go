
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/route_model.dart';
import 'auth_service.dart';

class RouteService {
  
Future<List<RouteModel>> getRoutes() async {
  final response = await http
      .get(
        Uri.parse('${AuthService.baseUrl}/routes'),
        headers: {'Accept': 'application/json'},
      )
      .timeout(const Duration(seconds: 15));

  final data = jsonDecode(response.body);

  if (response.statusCode == 200) {
    final List routesData = data['routes'] ?? [];
    return routesData
        .map((route) => RouteModel.fromJson(
              Map<String, dynamic>.from(route),
            ))
        .toList();
  }

  throw Exception(data['message'] ?? 'Unable to load routes.');
}
}
