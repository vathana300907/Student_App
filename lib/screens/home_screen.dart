import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../services/api_service.dart';
import 'features/add/add_student_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onViewStudents;
  const HomeScreen({super.key, required this.onViewStudents});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? _total;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final list = await ApiService.getStudents();
      if (!mounted) return;
      setState(() => _total = list.length);
    } catch (_) {
      if (!mounted) return;
      setState(() => _total = 0);
    }
  }

  Future<void> _addStudent() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddStudentScreen()),
    );
    if (result == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 260,
          child: Container(
            decoration: const BoxDecoration(
              gradient: kHeaderGradient,
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.menu, color: Colors.white, size: 30),
                      Icon(Icons.notifications_none,
                          color: Colors.white, size: 28),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Student\nManagement System',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Welcome back, Admin \u{1F44B}',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.school,
                          size: 88,
                          color: Colors.white.withValues(alpha: 0.9)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 235,
          left: 0,
          right: 0,
          bottom: 0,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Material(
                  color: cs.surface,
                  elevation: 3,
                  shadowColor: Colors.black26,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        const Icon(Icons.groups, size: 60, color: kPrimary),
                        const SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _total?.toString() ?? '-',
                              style: const TextStyle(
                                  fontSize: 40, fontWeight: FontWeight.bold),
                            ),
                            Text('Total Students',
                                style: TextStyle(
                                    fontSize: 16,
                                    color: cs.onSurfaceVariant)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _ActionButton(
                        icon: Icons.person_add_alt_1,
                        label: 'Add Student',
                        filled: true,
                        onTap: _addStudent,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _ActionButton(
                        icon: Icons.format_list_bulleted,
                        label: 'View Students',
                        filled: false,
                        onTap: widget.onViewStudents,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fg = filled ? Colors.white : kPrimary;
    return Material(
      color: filled ? kPrimary : cs.primaryContainer.withValues(alpha: 0.6),
      elevation: filled ? 4 : 0,
      shadowColor: kPrimary,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: SizedBox(
          height: 120,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: fg),
              const SizedBox(height: 10),
              Text(label,
                  style: TextStyle(
                      color: fg, fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
