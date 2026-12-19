import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../widgets/student_form.dart';


class AddStudentScreen extends StatelessWidget {
  const AddStudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1456F0),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Add Student',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: StudentForm(
        submitLabel: 'SAVE',
        onSubmit: (student) async {
          await ApiService.createStudent(student);
          if (context.mounted) Navigator.pop(context, true);
        },
      ),
    );
  }
}