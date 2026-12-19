import 'package:flutter/material.dart';
import '../../../models/student.dart';
import '../../../services/api_service.dart';


Future<bool> showDeleteStudentDialog(
    BuildContext context, Student student) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text('Delete Student ?'),
      content: Text(
          'Are you sure you want to delete this student?\n\n${student.studentCode}\n${student.fullName}'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('CANCEL'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: const Text('DELETE', style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
  if (confirmed != true) return false;

  try {
    await ApiService.deleteStudent(student.id!);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student deleted successfully')),
      );
    }
    return true;
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    }
    return false;
  }
}