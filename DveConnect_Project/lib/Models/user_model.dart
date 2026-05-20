class UserModel {
  final String uid;
  final String name;
  final String email;
  final double hourlyRate;
  final List<String> skills;
  final String status; // Available / Busy
  final double rating;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.hourlyRate,
    required this.skills,
    required this.status,
    required this.rating,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, String uid) {
    return UserModel(
      uid: uid,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      hourlyRate: (json['hourlyRate'] ?? 500).toDouble(),
      skills: List<String>.from(json['skills'] ?? ['Flutter', 'Dart']),
      status: json['status'] ?? 'Available',
      rating: (json['rating'] ?? 4.5).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'hourlyRate': hourlyRate,
      'skills': skills,
      'status': status,
      'rating': rating,
    };
  }
}