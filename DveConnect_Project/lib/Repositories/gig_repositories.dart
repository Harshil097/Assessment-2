import 'package:cloud_firestore/cloud_firestore.dart';
import '../Models/gig_model.dart';
import '../models/booking_model.dart';
import '../models/user_model.dart';

class GigRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ───────────────────────────────
  // GIGS
  // ───────────────────────────────

  // Saare gigs real-time stream se fetch karo
  Stream<List<GigModel>> getGigs() {
    return _firestore.collection('gigs').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return GigModel.fromJson(data);
      }).toList();
    });
  }

  // Single gig fetch karo
  Future<GigModel?> getGigById(String gigId) async {
    try {
      final doc = await _firestore.collection('gigs').doc(gigId).get();
      if (!doc.exists) return null;
      final data = doc.data()!;
      data['id'] = doc.id;
      return GigModel.fromJson(data);
    } catch (e) {
      return null;
    }
  }

  // Gig ka status update karo
  Future<void> updateGigStatus(String gigId, String status) async {
    await _firestore.collection('gigs').doc(gigId).update({
      'status': status,
    });
  }

  // ───────────────────────────────
  // BOOKINGS
  // ───────────────────────────────

  // Booking create karo + gig status update karo
  Future<void> bookGig({
    required String gigId,
    required String userId,
    required String gigTitle,
  }) async {
    // Step 1: Booking document banao
    await _firestore.collection('bookings').add({
      'gigId': gigId,
      'userId': userId,
      'gigTitle': gigTitle,
      'status': 'Pending',
      'timestamp': FieldValue.serverTimestamp(),
    });

    // Step 2: Gig ka status Booked karo
    await _firestore.collection('gigs').doc(gigId).update({
      'status': 'Booked',
    });
  }

  // User ki saari bookings real-time stream se fetch karo
  Stream<List<BookingModel>> getUserBookings(String userId) {
    return _firestore
        .collection('bookings')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => BookingModel.fromJson(doc.data(), doc.id))
        .toList());
  }

  // ───────────────────────────────
  // USERS
  // ───────────────────────────────

  // User ka data fetch karo
  Future<UserModel?> getUser(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists) return null;
      return UserModel.fromJson(doc.data()!, uid);
    } catch (e) {
      return null;
    }
  }

  // Naya user Firestore mein save karo (signup ke time)
  Future<void> createUser(UserModel user) async {
    await _firestore.collection('users').doc(user.uid).set(user.toJson());
  }

  // User ki availability update karo
  Future<void> updateAvailability(String uid, String status) async {
    await _firestore.collection('users').doc(uid).update({
      'status': status,
    });
  }

  // ───────────────────────────────
  // DUMMY DATA (sirf ek baar run karo)
  // ───────────────────────────────

  Future<void> addDummyGigs() async {
    final gigs = [
      {
        'title': 'Logo Design',
        'freelancerName': 'Rahul Shah',
        'category': 'Design',
        'status': 'Available',
        'price': 1500.0,
        'rating': 4.8,
        'isInstantBook': true,
        'isTopRated': true,
        'description':
        'Professional logo design with 3 revisions included. I will create a unique and modern logo for your brand.',
      },
      {
        'title': 'Flutter App Development',
        'freelancerName': 'Priya Patel',
        'category': 'Development',
        'status': 'Available',
        'price': 5000.0,
        'rating': 4.9,
        'isInstantBook': false,
        'isTopRated': true,
        'description':
        'Full Flutter app from scratch with Firebase integration. Clean architecture and state management included.',
      },
      {
        'title': 'Social Media Management',
        'freelancerName': 'Ankit Mehta',
        'category': 'Marketing',
        'status': 'Available',
        'price': 2000.0,
        'rating': 4.5,
        'isInstantBook': true,
        'isTopRated': false,
        'description':
        'Manage your Instagram, Facebook and Twitter accounts. Daily posting, story creation and engagement included.',
      },
      {
        'title': 'Video Editing',
        'freelancerName': 'Sneha Joshi',
        'category': 'Video',
        'status': 'Available',
        'price': 3000.0,
        'rating': 4.7,
        'isInstantBook': true,
        'isTopRated': false,
        'description':
        'Professional video editing with color grading and effects. YouTube, Reels and shorts all formats supported.',
      },
      {
        'title': 'SEO Optimization',
        'freelancerName': 'Dev Trivedi',
        'category': 'Marketing',
        'status': 'Available',
        'price': 2500.0,
        'rating': 4.6,
        'isInstantBook': false,
        'isTopRated': true,
        'description':
        'Complete on-page and off-page SEO. Keyword research, backlink building and monthly reports included.',
      },
    ];

    for (var gig in gigs) {
      await _firestore.collection('gigs').add(gig);
    }
  }
}