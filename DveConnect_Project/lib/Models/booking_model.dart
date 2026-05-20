import 'package:cloud_firestore/cloud_firestore.dart';

class BookingModel {
  final String id;
  final String gigId;
  final String gigTitle;
  final String userId;
  final String status; // Pending / Confirmed / Cancelled
  final DateTime? timestamp;

  BookingModel({
    required this.id,
    required this.gigId,
    required this.gigTitle,
    required this.userId,
    required this.status,
    this.timestamp,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json, String docId) {
    return BookingModel(
      id: docId,
      gigId: json['gigId'] ?? '',
      gigTitle: json['gigTitle'] ?? '',
      userId: json['userId'] ?? '',
      status: json['status'] ?? 'Pending',
      timestamp: json['timestamp'] != null
          ? (json['timestamp'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gigId': gigId,
      'gigTitle': gigTitle,
      'userId': userId,
      'status': status,
      'timestamp': FieldValue.serverTimestamp(),
    };
  }
}