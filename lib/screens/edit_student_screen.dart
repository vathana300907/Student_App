import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/api_service.dart';

class EditStudentScreen extends StatefulWidget {
  final Student student;

  const EditStudentScreen({super.key, required this.student});

  @override
  State<EditStudentScreen> createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends State<EditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _codeCtrl;
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;

  late String _gender;
  late String _major;
  late int _yearOfStudy;
  bool _isLoading = false;

  final List<String> _genders = ['Male', 'Female'];
  final List<String> _majors = ['IT', 'CS', 'Math', 'Physics', 'English'];
  final List<int> _years = [1, 2, 3, 4];

  @override
  void initState() {
    super.initState();
    _codeCtrl = TextEditingController(text: widget.student.studentCode);
    _nameCtrl = TextEditingController(text: widget.student.fullName);
    _emailCtrl = TextEditingController(text: widget.student.email);
    _phoneCtrl = TextEditingController(text: widget.student.phone);
    _gender = widget.student.gender;
    _major = widget.student.major;
    _yearOfStudy = widget.student.yearOfStudy;
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _update() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final updated = widget.student.copyWith(
        studentCode: _codeCtrl.text.trim(),
        fullName: _nameCtrl.text.trim(),
        gender: _gender,
        email: _emailCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        major: _major,
        yearOfStudy: _yearOfStudy,
      );
      await ApiService.updateStudent(widget.student.id!, updated);
      // ignore: use_build_context_synchronously
      Navigator.pop(context, true);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student updated successfully')),
      );
    } catch (e) {
      setState(() => _isLoading = false);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3F51B5),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Student',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel('Student Code'),
              _buildTextField(_codeCtrl, ''),
              const SizedBox(height: 12),
              _buildLabel('Full Name'),
              _buildTextField(_nameCtrl, ''),
              const SizedBox(height: 12),
              _buildLabel('Gender'),
              _buildDropdown<String>(
                value: _genders.contains(_gender) ? _gender : _genders[0],
                items: _genders,
                onChanged: (v) => setState(() => _gender = v!),
                display: (v) => v,
              ),
              const SizedBox(height: 12),
              _buildLabel('Email'),
              _buildTextField(_emailCtrl, '',
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 12),
              _buildLabel('Phone'),
              _buildTextField(_phoneCtrl, '',
                  keyboardType: TextInputType.phone),
              const SizedBox(height: 12),
              _buildLabel('Major'),
              _buildDropdown<String>(
                value: _majors.contains(_major) ? _major : _majors[0],
                items: _majors,
                onChanged: (v) => setState(() => _major = v!),
                display: (v) => v,
              ),
              const SizedBox(height: 12),
              _buildLabel('Year Of Study'),
              _buildDropdown<int>(
                value: _years.contains(_yearOfStudy) ? _yearOfStudy : _years[0],
                items: _years,
                onChanged: (v) => setState(() => _yearOfStudy = v!),
                display: (v) => v.toString(),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3F51B5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: _isLoading ? null : _update,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'UPDATE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
      validator: (v) =>
          (v == null || v.isEmpty) ? 'This field is required' : null,
    );
  }

  Widget _buildDropdown<T>({
    required T value,
    required List<T> items,
    required void Function(T?) onChanged,
    required String Function(T) display,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
      items: items
          .map((item) => DropdownMenuItem<T>(
                value: item,
                child: Text(display(item)),
              ))
          .toList(),
      onChanged: onChanged,
    );
  }
}
