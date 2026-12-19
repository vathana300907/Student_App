import 'package:flutter/material.dart';
import '../../../app_theme.dart';
import '../../../models/student.dart';


class StudentSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const StudentSearchBar(
      {super.key, required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search students...',
        prefixIcon: const Icon(Icons.search, color: kPrimary),
        filled: true,
        fillColor: cs.primaryContainer.withValues(alpha: 0.5),
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}


List<Student> filterStudents(List<Student> students, String query) {
  final q = query.toLowerCase();
  return students
      .where((s) =>
          s.fullName.toLowerCase().contains(q) ||
          s.studentCode.toLowerCase().contains(q))
      .toList();
}