import 'package:flutter/material.dart';
import '../data/destinations.dart';
import '../models/destination.dart';
import '../widgets/destination_card.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String search = '';
  String category = 'Tous';

  Future<void> open(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    if (mounted) setState(() {}); // rafraîchit les favoris au retour
  }

  void preview(Destination d) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Text('${d.name}\n${d.description}'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = destinations.where((d) {
      return (category == 'Tous' || d.category == category) &&
          d.name.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('TuniGuide'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => open(const FavoritesScreen()),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Rechercher',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => setState(() => search = value),
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final c in ['Tous', 'Histoire', 'Mer', 'Désert'])
                ChoiceChip(
                  label: Text(c),
                  selected: category == c,
                  onSelected: (_) => setState(() => category = c),
                ),
            ],
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                childAspectRatio: 0.8,
              ),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final d = results[index];
                return DestinationCard(
                  destination: d,
                  onTap: () => open(DetailScreen(destination: d)),
                  onDoubleTap: () =>
                      setState(() => d.isFavorite = !d.isFavorite),
                  onLongPress: () => preview(d),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}