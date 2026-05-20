class UserModel {

  final String id;
  final String fullName;
  final String email;
  final String role;

  final String? skills;
  final String? hourlyRate;

  final bool isAvailable;

  UserModel({

    required this.id,
    required this.fullName,
    required this.email,
    required this.role,

    this.skills,
    this.hourlyRate,

    this.isAvailable = true,
  });

  factory UserModel.fromJson(
      Map<String, dynamic> json) {

    return UserModel(

      id: json['id'] ?? '',

      fullName:
      json['fullName'] ?? '',

      email: json['email'] ?? '',

      role: json['role'] ?? '',

      skills: json['skills'],

      hourlyRate:
      json['hourlyRate'],

      isAvailable:
      json['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {

    return {

      'id': id,

      'fullName': fullName,

      'email': email,

      'role': role,

      'skills': skills,

      'hourlyRate': hourlyRate,

      'isAvailable': isAvailable,
    };
  }
}