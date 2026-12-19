import 'package:flutter/material.dart';
import '../../models/student.dart';

class StudentForm extends StatefulWidget {
  final Student? student;
  final String submitLabel;
  final Future<void> Function(Student student) onSubmit;

  const StudentForm({
    super.key,
    this.student,
    required this.submitLabel,
    required this.onSubmit,
  });

  @override
  State<StudentForm> createState() => _StudentFormState();
}

class _StudentFormState extends State<StudentForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _code;
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  String _gender = 'Male';
  String _major = 'IT';
  int _year = 1;
  bool _saving = false;

  static const _majors = ['IT', 'CS', 'Math', 'Physics', 'English'];

  @override
  void initState() {
    super.initState();
    final s = widget.student;
    _code = TextEditingController(text: s?.studentCode ?? '');
    _name = TextEditingController(text: s?.fullName ?? '');
    _email = TextEditingController(text: s?.email ?? '');
    _phone = TextEditingController(text: s?.phone ?? '');
    if (s != null) {
      _gender = s.gender;
      _major = _majors.contains(s.major) ? s.major : _majors.first;
      _year = s.yearOfStudy;
    }
  }

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final s = Student(
      id: widget.student?.id,
      studentCode: _code.text.trim(),
      fullName: _name.text.trim(),
      gender: _gender,
      email: _email.text.trim(),
      phone: _phone.text.trim(),
      major: _major,
      yearOfStudy: _year,
    );
    try {
      await widget.onSubmit(s);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _code,
            decoration: const InputDecoration(labelText: 'Student Code'),
            validator: (v) => v!.trim().isEmpty ? 'Required' : null,
          ),
          TextFormField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Full Name'),
            validator: (v) => v!.trim().isEmpty ? 'Required' : null,
          ),
          DropdownButtonFormField<String>(
            initialValue: _gender,
            decoration: const InputDecoration(labelText: 'Gender'),
            items: const ['Male', 'Female']
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (v) => setState(() => _gender = v!),
          ),
          TextFormField(
            controller: _email,
            decoration: const InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
            validator: (v) => v!.trim().isEmpty ? 'Required' : null,
          ),
          TextFormField(
            controller: _phone,
            decoration: const InputDecoration(labelText: 'Phone'),
            keyboardType: TextInputType.phone,
            validator: (v) => v!.trim().isEmpty ? 'Required' : null,
          ),
          DropdownButtonFormField<String>(
            initialValue: _major,
            decoration: const InputDecoration(labelText: 'Major'),
            items: _majors
                .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                .toList(),
            onChanged: (v) => setState(() => _major = v!),
          ),
          DropdownButtonFormField<int>(
            initialValue: _year,
            decoration: const InputDecoration(labelText: 'Year Of Study'),
            items: [1, 2, 3, 4]
                .map((y) => DropdownMenuItem(value: y, child: Text('Year $y')))
                .toList(),
            onChanged: (v) => setState(() => _year = v!),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _saving ? null : _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1456F0),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(widget.submitLabel,
                style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}