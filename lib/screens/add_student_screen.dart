import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/api_service.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _codeCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  String _gender = 'Male';
  String _major = 'IT';
  int _yearOfStudy = 1;
  bool _isLoading = false;

  final List<String> _genders = ['Male', 'Female'];
  final List<String> _majors = ['IT', 'CS', 'Math', 'Physics', 'English'];
  final List<int> _years = [1, 2, 3, 4];

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final student = Student(
        studentCode: _codeCtrl.text.trim(),
        fullName: _nameCtrl.text.trim(),
        gender: _gender,
        email: _emailCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        major: _major,
        yearOfStudy: _yearOfStudy,
      );
      await ApiService.createStudent(student);
      Navigator.pop(context, true);
    } catch (e) {
      setState(() => _isLoading = false);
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
          'Add Student',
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
              _buildTextField(_codeCtrl, 'Enter your student code'),
              const SizedBox(height: 12),
              _buildLabel('Full Name'),
              _buildTextField(_nameCtrl, 'Enter your full name'),
              const SizedBox(height: 12),
              _buildLabel('Gender'),
              _buildDropdown<String>(
                value: _gender,
                items: _genders,
                onChanged: (v) => setState(() => _gender = v!),
                display: (v) => v,
              ),
              const SizedBox(height: 12),
              _buildLabel('Email'),
              _buildTextField(_emailCtrl, 'Enter your email',
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 12),
              _buildLabel('Phone'),
              _buildTextField(_phoneCtrl, 'Enter your phone number',
                  keyboardType: TextInputType.phone),
              const SizedBox(height: 12),
              _buildLabel('Major'),
              _buildDropdown<String>(
                value: _major,
                items: _majors,
                onChanged: (v) => setState(() => _major = v!),
                display: (v) => v,
              ),
              const SizedBox(height: 12),
              _buildLabel('Year Of Study'),
              _buildDropdown<int>(
                value: _yearOfStudy,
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
                  onPressed: _isLoading ? null : _save,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'SAVE',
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
      validator: (v) => (v == null || v.isEmpty) ? 'This field is required' : null,
    );
  }

  Widget _buildDropdown<T>({
    required T value,
    required List<T> items,
    required void Function(T?) onChanged,
    required String Function(T) display,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
