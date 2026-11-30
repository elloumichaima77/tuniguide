import 'package:flutter/material.dart';
import '../data/destinations.dart';
import '../theme/app_theme.dart';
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
      appBar: AppBar(title: const Text('Mes favoris')),
      body: favorites.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: AppColors.heart),
                  SizedBox(height: 12),
                  Text('Aucun favori pour le moment'),
                  SizedBox(height: 4),
                  Text('Double-tapez sur une carte pour en ajouter un.',
                      style: TextStyle(color: Colors.black54)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final d = favorites[index];
                return Dismissible(
                  key: ValueKey(d.name),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.heart,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => setState(() => d.isFavorite = false),
                  child: Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(8),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(d.image,
                            width: 64, height: 64, fit: BoxFit.cover),
                      ),
                      title: Text(d.name,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(
                        d.category,
                        style: TextStyle(
                          color: AppColors.forCategory(d.category),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => DetailScreen(destination: d)),
                        );
                        if (mounted) setState(() {});
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}