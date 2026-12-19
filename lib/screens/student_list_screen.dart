import 'package:flutter/material.dart';
<<<<<<< HEAD
import '../app_theme.dart';
import '../models/student.dart';
import '../services/api_service.dart';
import 'student_detail_screen.dart';
import 'features/search/search_bar.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});
=======
import '../models/student.dart';
import '../services/api_service.dart';
import 'student_detail_screen.dart';
import 'add_student_screen.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({Key? key}) : super(key: key);
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  List<Student> _students = [];
  List<Student> _filtered = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

<<<<<<< HEAD
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

=======
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
  Future<void> _loadStudents() async {
    setState(() => _isLoading = true);
    try {
      final students = await ApiService.getStudents();
<<<<<<< HEAD
      if (!mounted) return;
      setState(() {
        _students = students;
        _isLoading = false;
      });
      _onSearch(_searchController.text);
    } catch (e) {
      if (!mounted) return;
=======
      setState(() {
        _students = students;
        _filtered = students;
        _isLoading = false;
      });
    } catch (e) {
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  void _onSearch(String query) {
<<<<<<< HEAD
    final q = query.toLowerCase();
    setState(() {
      _filtered = _students
          .where((s) =>
              s.fullName.toLowerCase().contains(q) ||
              s.studentCode.toLowerCase().contains(q))
=======
    setState(() {
      _filtered = _students
          .where((s) =>
              s.fullName.toLowerCase().contains(query.toLowerCase()) ||
              s.studentCode.toLowerCase().contains(query.toLowerCase()))
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
          .toList();
    });
  }

<<<<<<< HEAD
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

  Widget _avatar(Student student) {
    final image = _getStudentImage(student.studentCode);
    final initial =
        student.fullName.isNotEmpty ? student.fullName[0].toUpperCase() : '?';
    Widget fallback() => Container(
          width: 60,
          height: 60,
          alignment: Alignment.center,
          color: kPrimary.withValues(alpha: 0.12),
          child: Text(
            initial,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: kPrimary),
          ),
        );
    return ClipOval(
      child: image != null
          ? Image(
              image: image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => fallback(),
            )
          : fallback(),
    );
  }

  Widget _buildStudentTile(Student student) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: cs.surface,
        elevation: 1.5,
        shadowColor: Colors.black26,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StudentDetailScreen(student: student),
              ),
            );
            if (result == true) _loadStudents();
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _avatar(student),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.fullName,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text('ID: ${student.studentCode}',
                          style: TextStyle(color: cs.onSurfaceVariant)),
                      Text(student.major,
                          style: TextStyle(color: cs.onSurfaceVariant)),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return CurvedPage(
      title: 'Students',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
=======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3F51B5),
        title: const Text(
          'Students',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
<<<<<<< HEAD
                hintText: 'Search students...',
                prefixIcon: const Icon(Icons.search, color: kPrimary),
                filled: true,
                fillColor: cs.primaryContainer.withValues(alpha: 0.5),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
=======
                hintText: 'Search student...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
<<<<<<< HEAD
=======
          // Student List
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _loadStudents,
<<<<<<< HEAD
                    child: _filtered.isEmpty
                        ? ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: const [
                              SizedBox(height: 80),
                              Center(child: Text('No students found')),
                            ],
                          )
                        : ListView.builder(
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: _filtered.length,
                            itemBuilder: (context, index) =>
                                _buildStudentTile(_filtered[index]),
                          ),
=======
                    child: ListView.builder(
                      itemCount: _filtered.length,
                      itemBuilder: (context, index) {
                        final student = _filtered[index];
                        return _buildStudentTile(student);
                      },
                    ),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
                  ),
          ),
        ],
      ),
<<<<<<< HEAD
=======
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddStudentScreen()),
          );
          if (result == true) _loadStudents();
        },
        backgroundColor: const Color(0xFF3F51B5),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStudentTile(Student student) {
    return InkWell(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StudentDetailScreen(student: student),
          ),
        );
        if (result == true) _loadStudents();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Avatar
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.grey[200],
              child: const Icon(Icons.person, size: 30, color: Colors.grey),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.studentCode,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    student.fullName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${student.major} - Year ${student.yearOfStudy}',
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
>>>>>>> 3d2c5210f607fba5bed4912b61a5befef1e3881d
    );
  }
}
