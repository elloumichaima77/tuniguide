import 'package:flutter/material.dart';
import '../data/destinations.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final favorites = destinations.where((d) => d.isFavorite).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favoris')),
      body: favorites.isEmpty
          ? const Center(child: Text('Aucun favori'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final d = favorites[index];
                return Dismissible(
                  key: ValueKey(d.name),
                  background: Container(color: Colors.red),
                  onDismissed: (_) => setState(() => d.isFavorite = false),
                  child: ListTile(
                    title: Text(d.name),
                    subtitle: Text(d.category),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => DetailScreen(destination: d)),
                      );
                      if (mounted) setState(() {});
                    },
                  ),
                );
              },
            ),
    );
  }
}