import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://your-server.com/api';
  static String? _apiKey;
  
  static void setApiKey(String key) {
    _apiKey = key;
  }

  // Send command to phone
  static Future<Map<String, dynamic>> sendCommand({
    required String deviceId,
    required String command,
    Map<String, dynamic>? params,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/command'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      },
      body: jsonEncode({
        'deviceId': deviceId,
        'command': command,
        'params': params,
      }),
    );

    return jsonDecode(response.body);
  }

  // Get device info
  static Future<Map<String, dynamic>> getDeviceInfo(String deviceId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/device/$deviceId'),
      headers: {
        'Authorization': 'Bearer $_apiKey',
      },
    );

    return jsonDecode(response.body);
  }

  // Get SMS messages
  static Future<List<Map<String, dynamic>>> getSms({
    required String deviceId,
    int limit = 50,
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/sms/$deviceId?limit=$limit'),
      headers: {
        'Authorization': 'Bearer $_apiKey',
      },
    );

    return List.from(jsonDecode(response.body));
  }

  // Send SMS
  static Future<Map<String, dynamic>> sendSms({
    required String deviceId,
    required String phone,
    required String message,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/sms/send'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      },
      body: jsonEncode({
        'deviceId': deviceId,
        'phone': phone,
        'message': message,
      }),
    );

    return jsonDecode(response.body);
  }

  // Get location
  static Future<Map<String, dynamic>> getLocation(String deviceId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/location/$deviceId'),
      headers: {
        'Authorization': 'Bearer $_apiKey',
      },
    );

    return jsonDecode(response.body);
  }

  // Capture photo
  static Future<Map<String, dynamic>> capturePhoto({
    required String deviceId,
    String camera = 'back',
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/camera/capture'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      },
      body: jsonEncode({
        'deviceId': deviceId,
        'camera': camera,
      }),
    );

    return jsonDecode(response.body);
  }

  // Get installed apps
  static Future<List<Map<String, dynamic>>> getApps(String deviceId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/apps/$deviceId'),
      headers: {
        'Authorization': 'Bearer $_apiKey',
      },
    );

    return List.from(jsonDecode(response.body));
  }

  // Open app
  static Future<Map<String, dynamic>> openApp({
    required String deviceId,
    required String packageName,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/apps/open'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      },
      body: jsonEncode({
        'deviceId': deviceId,
        'packageName': packageName,
      }),
    );

    return jsonDecode(response.body);
  }

  // Get notifications
  static Future<List<Map<String, dynamic>>> getNotifications(String deviceId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/notifications/$deviceId'),
      headers: {
        'Authorization': 'Bearer $_apiKey',
      },
    );

    return List.from(jsonDecode(response.body));
  }
}
