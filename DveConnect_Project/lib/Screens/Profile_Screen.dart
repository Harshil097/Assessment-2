import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Repositories/gig_repositories.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = '';
  double hourlyRate = 500.0;
  List<String> skills = ['Flutter', 'Dart', 'Firebase'];
  bool isAvailable = true;
  bool _isLoading = false;

  final _repository = GigRepository();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        setState(() {
          userName = doc['name'] ?? user.displayName ?? 'Freelancer';
          hourlyRate = (doc['hourlyRate'] ?? 500).toDouble();
          isAvailable = (doc['status'] ?? 'Available') == 'Available';
        });
      } else {
        setState(() {
          userName = user.displayName ?? user.email?.split('@')[0] ?? 'Freelancer';
        });
      }
    } catch (e) {
      // try-catch: null ya network error handle karo
      setState(() {
        userName = 'Freelancer';
      });
    }
  }

  // String interpolation
  String get profileSummary =>
      'Freelancer $userName charges ₹${hourlyRate.toStringAsFixed(0)}/hr.';

  // Toggle using setState
  Future<void> _toggleAvailability() async {
    setState(() {
      isAvailable = !isAvailable;
      _isLoading = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await _repository.updateAvailability(
          user.uid,
          isAvailable ? 'Available' : 'Busy',
        );
      }
    } catch (e) {
      setState(() => isAvailable = !isAvailable);
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // CircleAvatar
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.deepPurple,
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    Text(userName, style: textTheme.headlineMedium),
                    const SizedBox(height: 4),

                    // String interpolation bio
                    Text(
                      profileSummary,
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 10),

                    // Star Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ...List.generate(
                          4,
                              (_) => const Icon(Icons.star, color: Colors.amber, size: 20),
                        ),
                        const Icon(Icons.star_half, color: Colors.amber, size: 20),
                        const SizedBox(width: 6),
                        Text('4.5',
                            style: textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Skills Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('My Skills', style: textTheme.headlineMedium),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: skills
                          .map((s) => Chip(
                        label: Text(
                          s,
                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        backgroundColor: Colors.deepPurple.shade50,
                        side: BorderSide(color: Colors.deepPurple.shade100),
                      ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Availability Toggle Button (setState)
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isAvailable ? Colors.teal : Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: _isLoading ? null : _toggleAvailability,
                icon: _isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : Icon(isAvailable ? Icons.check_circle : Icons.cancel),
                label: Text(
                  isAvailable ? 'Available for Hire' : 'Busy',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Logout
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.deepPurple,
                  side: const BorderSide(color: Colors.deepPurple),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                },
                icon: const Icon(Icons.logout),
                label: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}