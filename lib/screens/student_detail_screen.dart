import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/api_service.dart';
<<<<<<< HEAD
import 'features/edit/edit_student_screen.dart';
import 'features/delete/delete_student_dialog.dart';
=======
import 'edit_student_screen.dart';
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d

class StudentDetailScreen extends StatelessWidget {
  final Student student;

<<<<<<< HEAD
  const StudentDetailScreen({super.key, required this.student});

  ImageProvider? _getStudentImage(String studentCode) {
    switch (studentCode.toUpperCase()) {
      case 'ST001':
        return const AssetImage('assets/images/st001.jpg');
      case 'ST002':
        return const AssetImage('assets/images/st002.jpg');
      case 'ST003':
        return const AssetImage('assets/images/st003.jpg');
      case 'ST004':
        return const AssetImage('assets/images/st004.jpg');
      default:
        return null;
    }
  }

  void _confirmDelete(BuildContext pageContext) {
    showDialog(
      context: pageContext,
      builder: (dialogContext) => AlertDialog(
=======
  const StudentDetailScreen({Key? key, required this.student}) : super(key: key);

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
<<<<<<< HEAD
=======
            // Trash icon
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                shape: BoxShape.circle,
              ),
<<<<<<< HEAD
              child: const Icon(Icons.delete_outline,
                  size: 44, color: Color(0xFF1456F0)),
=======
              child: const Icon(Icons.delete_outline, size: 44, color: Color(0xFF3F51B5)),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
            ),
            const SizedBox(height: 16),
            const Text(
              'Delete Student ?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Are you sure you want to delete this student.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              student.studentCode,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              student.fullName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
<<<<<<< HEAD
                    onPressed: () => Navigator.pop(dialogContext),
=======
                    onPressed: () => Navigator.pop(context),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('CANCEL',
                        style: TextStyle(color: Colors.grey)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
<<<<<<< HEAD
                      Navigator.pop(dialogContext); // បិទ dialog
                      try {
                        await ApiService.deleteStudent(student.id!);
                        if (!pageContext.mounted) return;
                        Navigator.pop(pageContext, true); // ត្រឡប់ទៅ list
                        ScaffoldMessenger.of(pageContext).showSnackBar(
=======
                      Navigator.pop(context);
                      try {
                        await ApiService.deleteStudent(student.id!);
                        Navigator.pop(context, true);
                        ScaffoldMessenger.of(context).showSnackBar(
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
                          const SnackBar(
                              content: Text('Student deleted successfully')),
                        );
                      } catch (e) {
<<<<<<< HEAD
                        if (!pageContext.mounted) return;
                        ScaffoldMessenger.of(pageContext).showSnackBar(
=======
                        ScaffoldMessenger.of(context).showSnackBar(
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
                          SnackBar(content: Text('Error: ${e.toString()}')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('DELETE',
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
<<<<<<< HEAD
            ),
=======
            )
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget _placeholderAvatar() {
    return Container(
      width: 110,
      height: 110,
      color: Colors.grey[300],
      child: const Icon(Icons.person, size: 60, color: Colors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    final image = _getStudentImage(student.studentCode);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1456F0),
=======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3F51B5),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Student Detail',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
<<<<<<< HEAD
            // Avatar (បើគ្មានរូបក្នុង assets បង្ហាញ icon ជំនួស)
            ClipOval(
              child: image != null
                  ? Image(
                      image: image,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _placeholderAvatar(),
                    )
                  : _placeholderAvatar(),
=======
            // Avatar
            const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 60, color: Colors.white),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
            ),
            const SizedBox(height: 24),
            // Info rows
            _buildInfoRow('Student Code', student.studentCode),
            _buildInfoRow('Full Name', student.fullName),
            _buildInfoRow('Gender', student.gender),
            _buildInfoRow('Email', student.email),
            _buildInfoRow('Phone', student.phone),
            _buildInfoRow('Major', student.major),
            _buildInfoRow('Year Of Study', student.yearOfStudy.toString()),
            const SizedBox(height: 32),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditStudentScreen(student: student),
                        ),
                      );
<<<<<<< HEAD
                      if (result == true && context.mounted) {
                        Navigator.pop(context, true);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1456F0),
=======
                      if (result == true) Navigator.pop(context, true);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3F51B5),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'EDIT',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _confirmDelete(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'DELETE',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
<<<<<<< HEAD
              value.isEmpty ? '-' : value,
=======
              value,
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}
<<<<<<< HEAD


=======
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
