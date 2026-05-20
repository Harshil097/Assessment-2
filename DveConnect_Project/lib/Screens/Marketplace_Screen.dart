import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Providers/gig_provider.dart';
import '../Widgets/gig_card.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GigProvider>();
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketplace'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: provider.searchGigs,
              decoration: const InputDecoration(
                hintText: 'Search gigs or freelancers...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _FilterChip(label: 'All', filter: 'All', provider: provider),
                const SizedBox(width: 8),
                _FilterChip(label: '⚡ Instant Book', filter: 'InstantBook', provider: provider),
                const SizedBox(width: 8),
                _FilterChip(label: '⭐ Top Rated', filter: 'TopRated', provider: provider),
                const SizedBox(width: 8),
                _FilterChip(label: '💰 Low Price', filter: 'PriceLow', provider: provider),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Result count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${provider.gigs.length} gigs found',
                style: textTheme.bodyMedium,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Gig List
          Expanded(
            child: provider.gigs.isEmpty
                ? const Center(
              child: CircularProgressIndicator(color: Colors.deepPurple),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: provider.gigs.length,
              itemBuilder: (context, index) {
                return GigCard(gig: provider.gigs[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final String filter;
  final GigProvider provider;

  const _FilterChip({
    required this.label,
    required this.filter,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: false,
      onSelected: (_) => provider.setFilter(filter),
      backgroundColor: Colors.deepPurple.shade50,
      selectedColor: Colors.deepPurple.shade100,
      labelStyle: const TextStyle(color: Colors.deepPurple),
      checkmarkColor: Colors.deepPurple,
    );
  }
}