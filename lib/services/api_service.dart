import 'dart:convert';
<<<<<<< HEAD
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
=======
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
import 'package:http/http.dart' as http;
import '../models/student.dart';

class ApiService {
<<<<<<< HEAD
  static const String _physicalDeviceUrl = '';

  static String get baseUrl {
    if (_physicalDeviceUrl.isNotEmpty) return _physicalDeviceUrl;
    if (kIsWeb) return 'http://localhost:8000/api';
    if (Platform.isAndroid) return 'http://10.0.2.2:8000/api'; // Android emulator
    return 'http://127.0.0.1:8000/api'; // iOS simulator / desktop
  }

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static String _errorMessage(http.Response r, String fallback) {
    try {
      final body = jsonDecode(r.body);
      if (body is Map && body['errors'] is Map) {
        final errors = body['errors'] as Map;
        return errors.values.map((e) => (e as List).first).join('\n');
      }
      if (body is Map && body['message'] is String) return body['message'];
    } catch (_) {}
    return fallback;
  }

  static Future<List<Student>> getStudents() async {
    final response =
        await http.get(Uri.parse('$baseUrl/students'), headers: _headers);
=======
  static const String baseUrl = 'http://localhost:8080/api';
  // static const String baseUrl = 'http://10.0.2.2:8080/api';
  // ប្រើ IP នេះ សម្រាប់ Real Phone
  // static const String baseUrl = 'http://192.168.210.83:8080/api/students';
  // static const String baseUrl = 'http://192.168.210.83:8080/api';

  static Future<List<Student>> getStudents() async {
    final response = await http.get(Uri.parse('$baseUrl/students'));
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Student.fromJson(e)).toList();
    }
    throw Exception('Failed to load students');
  }

  static Future<Student> getStudentById(int id) async {
<<<<<<< HEAD
    final response =
        await http.get(Uri.parse('$baseUrl/students/$id'), headers: _headers);
=======
    final response = await http.get(Uri.parse('$baseUrl/students/$id'));
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
    if (response.statusCode == 200) {
      return Student.fromJson(jsonDecode(response.body));
    }
    throw Exception('Student not found');
  }

  static Future<Student> createStudent(Student student) async {
    final response = await http.post(
      Uri.parse('$baseUrl/students'),
<<<<<<< HEAD
      headers: _headers,
=======
      headers: {'Content-Type': 'application/json'},
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
      body: jsonEncode(student.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Student.fromJson(jsonDecode(response.body));
    }
<<<<<<< HEAD
    throw Exception(_errorMessage(response, 'Failed to create student'));
=======
    throw Exception('Failed to create student');
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
  }

  static Future<Student> updateStudent(int id, Student student) async {
    final response = await http.put(
      Uri.parse('$baseUrl/students/$id'),
<<<<<<< HEAD
      headers: _headers,
=======
      headers: {'Content-Type': 'application/json'},
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
      body: jsonEncode(student.toJson()),
    );
    if (response.statusCode == 200) {
      return Student.fromJson(jsonDecode(response.body));
    }
<<<<<<< HEAD
    throw Exception(_errorMessage(response, 'Failed to update student'));
=======
    throw Exception('Failed to update student');
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
  }

  static Future<void> deleteStudent(int id) async {
    final response =
<<<<<<< HEAD
        await http.delete(Uri.parse('$baseUrl/students/$id'), headers: _headers);
=======
        await http.delete(Uri.parse('$baseUrl/students/$id'));
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete student');
    }
  }
}