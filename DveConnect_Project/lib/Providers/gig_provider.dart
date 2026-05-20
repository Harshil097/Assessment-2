import 'package:flutter/material.dart';
import '../Models/gig_model.dart';
import '../Repositories/gig_repositories.dart';
import '../models/user_model.dart';

class GigProvider extends ChangeNotifier {
  final GigRepository _repository = GigRepository();

  // ───────────────────────────────
  // STATE VARIABLES
  // ───────────────────────────────

  List<GigModel> _allGigs = [];
  List<GigModel> _filteredGigs = [];
  UserModel? _currentUser;

  String _searchQuery = '';
  String _activeFilter = 'All'; // All / InstantBook / TopRated / PriceLow

  // Booking state machine: '' / loading / success / error
  String _bookingStatus = '';

  bool _isUserLoading = false;

  // ───────────────────────────────
  // GETTERS
  // ───────────────────────────────

  List<GigModel> get gigs => _filteredGigs;
  UserModel? get currentUser => _currentUser;
  String get bookingStatus => _bookingStatus;
  String get activeFilter => _activeFilter;
  bool get isUserLoading => _isUserLoading;

  // Service fee calculator — 10% platform cut
  double calculateServiceFee(double amount) => amount * 0.10;

  // ───────────────────────────────
  // GIGS
  // ───────────────────────────────

  // Firestore se real-time gigs listen karo
  void listenToGigs() {
    _repository.getGigs().listen((gigList) {
      _allGigs = gigList;
      _applyFilters();
      notifyListeners();
    });
  }

  // Search gigs by title or freelancer name
  void searchGigs(String query) {
    _searchQuery = query.toLowerCase().trim();
    _applyFilters();
    notifyListeners();
  }

  // Filter set karo
  void setFilter(String filter) {
    _activeFilter = filter;
    _applyFilters();
    notifyListeners();
  }

  // Search + Filter dono ek saath apply karo
  void _applyFilters() {
    List<GigModel> result = List.from(_allGigs);

    // Search filter
    if (_searchQuery.isNotEmpty) {
      result = result.where((g) {
        return g.title.toLowerCase().contains(_searchQuery) ||
            g.freelancerName.toLowerCase().contains(_searchQuery) ||
            g.category.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    // Category filter
    switch (_activeFilter) {
      case 'InstantBook':
        result = result.where((g) => g.isInstantBook).toList();
        break;
      case 'TopRated':
        result = result.where((g) => g.isTopRated).toList();
        break;
      case 'PriceLow':
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      default:
        break; // 'All' — koi filter nahi
    }

    _filteredGigs = result;
  }

  // ───────────────────────────────
  // BOOKING — Multi-step State Machine
  // ───────────────────────────────

  Future<void> bookGig({
    required String gigId,
    required String userId,
    required String gigTitle,
  }) async {
    // Step 1 — Loading state
    _bookingStatus = 'loading';
    notifyListeners();

    try {
      // Step 2 — Repository call
      await _repository.bookGig(
        gigId: gigId,
        userId: userId,
        gigTitle: gigTitle,
      );

      // Step 3 — Success state
      _bookingStatus = 'success';
    } catch (e) {
      // Step 3 — Error state
      _bookingStatus = 'error';
    }

    notifyListeners();
  }

  // Booking status reset karo (new gig pe jaane ke baad)
  void resetBookingStatus() {
    _bookingStatus = '';
    notifyListeners();
  }

  // ───────────────────────────────
  // USER
  // ───────────────────────────────

  // User ka data load karo
  Future<void> loadUser(String uid) async {
    _isUserLoading = true;
    notifyListeners();

    try {
      _currentUser = await _repository.getUser(uid);
    } catch (e) {
      _currentUser = null;
    }

    _isUserLoading = false;
    notifyListeners();
  }

  // Availability toggle karo — Available / Busy
  Future<void> toggleAvailability(String uid) async {
    if (_currentUser == null) return;

    final newStatus =
    _currentUser!.status == 'Available' ? 'Busy' : 'Available';

    try {
      await _repository.updateAvailability(uid, newStatus);

      // Local state update (Firestore pe wait na karo)
      _currentUser = UserModel(
        uid: _currentUser!.uid,
        name: _currentUser!.name,
        email: _currentUser!.email,
        hourlyRate: _currentUser!.hourlyRate,
        skills: _currentUser!.skills,
        status: newStatus,
        rating: _currentUser!.rating,
      );

      notifyListeners();
    } catch (e) {
      // Error pe kuch mat karo — status wahi rahega
    }
  }
}