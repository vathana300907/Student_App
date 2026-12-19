import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/student.dart';
import '../services/api_service.dart';
import 'student_detail_screen.dart';
import 'features/search/search_bar.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadStudents() async {
    setState(() => _isLoading = true);
    try {
      final students = await ApiService.getStudents();
      if (!mounted) return;
      setState(() {
        _students = students;
        _isLoading = false;
      });
      _onSearch(_searchController.text);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  void _onSearch(String query) {
    final q = query.toLowerCase();
    setState(() {
      _filtered = _students
          .where((s) =>
              s.fullName.toLowerCase().contains(q) ||
              s.studentCode.toLowerCase().contains(q))
          .toList();
    });
  }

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
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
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
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _loadStudents,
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
                  ),
          ),
        ],
      ),
    );
  }
}
