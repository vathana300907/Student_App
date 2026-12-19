class Student {
  final int? id;
  final String studentCode;
  final String fullName;
  final String gender;
  final String email;
  final String phone;
  final String major;
  final int yearOfStudy;

  Student({
    this.id,
    required this.studentCode,
    required this.fullName,
    required this.gender,
    required this.email,
    required this.phone,
    required this.major,
    required this.yearOfStudy,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as int?,
      studentCode: (json['studentCode'] ?? '').toString(),
      fullName: (json['fullName'] ?? '').toString(),
      gender: (json['gender'] ?? 'Male').toString(),
      email: (json['email'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      major: (json['major'] ?? '').toString(),
      yearOfStudy: int.tryParse((json['yearOfStudy'] ?? 1).toString()) ?? 1,
    );
  }

  Map<String, dynamic> toJson() => {
        'studentCode': studentCode,
        'fullName': fullName,
        'gender': gender,
        'email': email,
        'phone': phone,
        'major': major,
        'yearOfStudy': yearOfStudy,
      };
}