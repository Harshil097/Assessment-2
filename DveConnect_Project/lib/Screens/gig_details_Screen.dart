import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../Models/gig_model.dart';
import '../Providers/gig_provider.dart';

class GigDetailScreen extends StatelessWidget {
  final GigModel gig;

  const GigDetailScreen({super.key, required this.gig});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GigProvider>();
    final user = FirebaseAuth.instance.currentUser;
    final fee = provider.calculateServiceFee(gig.price);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(gig.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Freelancer Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.deepPurple,
                      child: Text(
                        gig.freelancerName[0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(gig.freelancerName, style: textTheme.headlineMedium?.copyWith(fontSize: 18)),
                          Text(gig.category, style: textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),
                        Text(
                          '${gig.rating}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Badges Row
            Row(
              children: [
                if (gig.isInstantBook)
                  _Badge(label: '⚡ Instant Book', color: Colors.deepPurple.shade50, textColor: Colors.deepPurple),
                if (gig.isInstantBook) const SizedBox(width: 8),
                if (gig.isTopRated)
                  _Badge(label: '⭐ Top Rated', color: Colors.amber.shade50, textColor: Colors.amber.shade800),
              ],
            ),

            const SizedBox(height: 16),

            // Description
            Text('About this Gig', style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(gig.description, style: textTheme.bodyLarge),

            const SizedBox(height: 20),

            // Price Breakdown
            Text('Price Breakdown', style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _PriceRow(label: 'Gig Price', value: '₹${gig.price.toStringAsFixed(0)}'),
                    const SizedBox(height: 8),
                    _PriceRow(label: 'Service Fee (10%)', value: '₹${fee.toStringAsFixed(0)}'),
                    const Divider(height: 20),
                    _PriceRow(
                      label: 'Total',
                      value: '₹${(gig.price + fee).toStringAsFixed(0)}',
                      isBold: true,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Hire Button — 3 states
            _HireButton(provider: provider, gig: gig, userId: user?.uid ?? ''),

            // Status Messages
            if (provider.bookingStatus == 'success')
              Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.teal),
                    SizedBox(width: 8),
                    Text('Booking Confirmed!',
                        style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

            if (provider.bookingStatus == 'error')
              Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.error_outline, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Something went wrong. Try again.',
                        style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HireButton extends StatelessWidget {
  final GigProvider provider;
  final GigModel gig;
  final String userId;

  const _HireButton({
    required this.provider,
    required this.gig,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    if (provider.bookingStatus == 'loading') {
      return ElevatedButton(
        onPressed: null,
        child: const SizedBox(
          height: 22,
          width: 22,
          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
        ),
      );
    }

    return ElevatedButton(
      onPressed: gig.status == 'Booked'
          ? null
          : () async {
        await provider.bookGig(
          gigId: gig.id,
          userId: userId,
          gigTitle: gig.title,
        );
      },
      child: Text(
        gig.status == 'Booked'
            ? 'Already Booked'
            : 'Hire Now – ₹${gig.price.toStringAsFixed(0)}',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _PriceRow({required this.label, required this.value, this.isBold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 16 : 14,
            )),
        Text(value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 16 : 14,
              color: isBold ? Colors.deepPurple : null,
            )),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const _Badge({required this.label, required this.color, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600, fontSize: 13)),
    );
  }
}