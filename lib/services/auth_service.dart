
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';

class AuthService {
  // On a physical Android phone, use the computer's Wi-Fi IP address.
  // Change API_BASE_URL when the computer's IP address changes.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://172.16.19.119:5005/api',
  );

  // Convert backend response into Map safely.
  Map<String, dynamic> _decodeResponse(String body) {
    try {
      final decoded = jsonDecode(body);

      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      throw Exception('Invalid server response.');
    } catch (e) {
      if (e is FormatException) {
        throw Exception('Server returned an invalid response.');
      }
      rethrow;
    }
  }

  // REGISTER
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String role,
    String? cnic,
    String? licenseNo,
  }) async {
    try {
      final body = {
        'name': name.trim(),
        'email': email.trim(),
        'password': password,
        'role': role,
      };

      // Optional driver details.
      if (cnic != null && cnic.trim().isNotEmpty) {
        body['cnic'] = cnic.trim();
      }

      if (licenseNo != null && licenseNo.trim().isNotEmpty) {
        body['licenseNo'] = licenseNo.trim();
      }

      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(body),
      );

      final data = _decodeResponse(response.body);

      if (response.statusCode == 201) {
        return data;
      }

      throw Exception(
        data['message'] ?? 'Registration failed.',
      );
    } catch (e) {
      throw Exception(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  // LOGIN
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email.trim(),
          'password': password,
        }),
      );

      final data = _decodeResponse(response.body);

      if (response.statusCode == 200) {
        await _saveSession(data);
        return data;
      }

      throw Exception(
        data['message'] ?? 'Login failed.',
      );
    } catch (e) {
      throw Exception(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  // SAVE LOGIN SESSION
  Future<void> _saveSession(
    Map<String, dynamic> data,
  ) async {
    final token = data['token'];
    final user = data['user'];

    if (token == null || user == null) {
      throw Exception('Token or user information missing.');
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('token', token.toString());

    await prefs.setString(
      'user',
      jsonEncode(user),
    );

    await prefs.setString(
      'userName',
      user['name']?.toString() ?? 'User',
    );

    await prefs.setString(
      'userRole',
      user['role']?.toString() ?? '',
    );

    await prefs.setBool('isLoggedIn', true);
  }

  // LOGOUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('token');
    await prefs.remove('user');
    await prefs.remove('userName');
    await prefs.remove('userRole');

    await prefs.setBool('isLoggedIn', false);
  }

  // GET TOKEN
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('token');
  }

  // GET SAVED USER
  Future<UserModel?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();

    final userJson = prefs.getString('user');

    if (userJson == null || userJson.isEmpty) {
      return null;
    }

    final userData = jsonDecode(userJson);

    return UserModel.fromJson(userData);
  }

  // GET LOGGED-IN USER FROM BACKEND
  Future<Map<String, dynamic>> getMe() async {
    try {
      final token = await getToken();

      if (token == null || token.isEmpty) {
        throw Exception('Please login again.');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/auth/me'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final data = _decodeResponse(response.body);

      if (response.statusCode == 200) {
        return data;
      }

      throw Exception(
        data['message'] ?? 'Unable to load profile.',
      );
    } catch (e) {
      throw Exception(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }
}
