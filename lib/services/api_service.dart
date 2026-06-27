import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8080/api';
  // static const String baseUrl = 'http://10.0.2.2:8080/api';
  // ប្រើ IP នេះ សម្រាប់ Real Phone
  // static const String baseUrl = 'http://192.168.210.83:8080/api/students';
  // static const String baseUrl = 'http://192.168.210.83:8080/api';

  static Future<List<Student>> getStudents() async {
    final response = await http.get(Uri.parse('$baseUrl/students'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Student.fromJson(e)).toList();
    }
    throw Exception('Failed to load students');
  }

  static Future<Student> getStudentById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/students/$id'));
    if (response.statusCode == 200) {
      return Student.fromJson(jsonDecode(response.body));
    }
    throw Exception('Student not found');
  }

  static Future<Student> createStudent(Student student) async {
    final response = await http.post(
      Uri.parse('$baseUrl/students'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(student.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Student.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to create student');
  }

  static Future<Student> updateStudent(int id, Student student) async {
    final response = await http.put(
      Uri.parse('$baseUrl/students/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(student.toJson()),
    );
    if (response.statusCode == 200) {
      return Student.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to update student');
  }

  static Future<void> deleteStudent(int id) async {
    final response =
        await http.delete(Uri.parse('$baseUrl/students/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete student');
    }
  }
}