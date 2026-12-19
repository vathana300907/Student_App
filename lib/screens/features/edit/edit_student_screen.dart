import 'package:flutter/material.dart';
import '../../../models/student.dart';
import '../../../services/api_service.dart';
import '../../widgets/student_form.dart';


class EditStudentScreen extends StatelessWidget {
  final Student student;
  const EditStudentScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1456F0),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Edit Student',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: StudentForm(
        student: student,
        submitLabel: 'UPDATE',
        onSubmit: (updated) async {
          await ApiService.updateStudent(student.id!, updated);
          if (context.mounted) Navigator.pop(context, true);
        },
      ),
    );
  }
}