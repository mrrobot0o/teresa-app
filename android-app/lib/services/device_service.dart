import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class DeviceService {
  static const String baseUrl = 'https://your-server.com/api';
  static String? _apiKey;
  static String? _deviceId;
  
  static String? get deviceId => _deviceId;
  
  static void setApiKey(String key) {
    _apiKey = key;
  }
  
  static void setDeviceId(String id) {
    _deviceId = id;
  }

  // Register device with server
  static Future<bool> registerDevice({
    required String name,
    required String model,
    required String osVersion,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/device/register'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'name': name,
          'model': model,
          'osVersion': osVersion,
          'platform': 'android',
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _deviceId = data['deviceId'];
        return true;
      }
      return false;
    } catch (e) {
      print('Error registering device: $e');
      return false;
    }
  }

  // Get pending commands from server
  static Future<List<Map<String, dynamic>>> getCommands() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/device/$_deviceId/commands'),
        headers: {
          'Authorization': 'Bearer $_apiKey',
        },
      );

      if (response.statusCode == 200) {
        return List.from(jsonDecode(response.body));
      }
      return [];
    } catch (e) {
      print('Error getting commands: $e');
      return [];
    }
  }

  // Send command result to server
  static Future<bool> sendResult({
    required String commandId,
    required Map<String, dynamic> result,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/device/$_deviceId/command/$commandId/result'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode(result),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error sending result: $e');
      return false;
    }
  }

  // Send heartbeat
  static Future<bool> sendHeartbeat() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/device/$_deviceId/heartbeat'),
        headers: {
          'Authorization': 'Bearer $_apiKey',
        },
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error sending heartbeat: $e');
      return false;
    }
  }
}
