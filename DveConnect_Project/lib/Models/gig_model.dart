class GigModel {
  final String id;
  final String title;
  final String freelancerName;
  final String category;
  final String status; // Available / Booked / Pending
  final double price;
  final double rating;
  final bool isInstantBook;
  final bool isTopRated;
  final String description;

  GigModel({
    required this.id,
    required this.title,
    required this.freelancerName,
    required this.category,
    required this.status,
    required this.price,
    required this.rating,
    required this.isInstantBook,
    required this.isTopRated,
    required this.description,
  });

  // JSON se GigModel banao (Firestore / API ke liye)
  factory GigModel.fromJson(Map<String, dynamic> json) {
    return GigModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      freelancerName: json['freelancerName'] ?? '',
      category: json['category'] ?? '',
      status: json['status'] ?? 'Available',
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      isInstantBook: json['isInstantBook'] ?? false,
      isTopRated: json['isTopRated'] ?? false,
      description: json['description'] ?? '',
    );
  }

  // GigModel ko JSON mein convert karo (Firestore save ke liye)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'freelancerName': freelancerName,
      'category': category,
      'status': status,
      'price': price,
      'rating': rating,
      'isInstantBook': isInstantBook,
      'isTopRated': isTopRated,
      'description': description,
    };
  }
}