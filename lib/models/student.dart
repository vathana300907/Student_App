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
      id: json['id'],
      studentCode: json['studentCode'] ?? json['student_code'] ?? '',
      fullName: json['fullName'] ?? json['full_name'] ?? '',
      gender: json['gender'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      major: json['major'] ?? '',
      yearOfStudy: json['yearOfStudy'] ?? json['year_of_study'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentCode': studentCode,
      'fullName': fullName,
      'gender': gender,
      'email': email,
      'phone': phone,
      'major': major,
      'yearOfStudy': yearOfStudy,
    };
  }

  Student copyWith({
    int? id,
    String? studentCode,
    String? fullName,
    String? gender,
    String? email,
    String? phone,
    String? major,
    int? yearOfStudy,
  }) {
    return Student(
      id: id ?? this.id,
      studentCode: studentCode ?? this.studentCode,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      major: major ?? this.major,
      yearOfStudy: yearOfStudy ?? this.yearOfStudy,
    );
  }
}
