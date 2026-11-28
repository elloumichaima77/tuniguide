import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/destination.dart';
import 'review_screen.dart';

class DetailScreen extends StatefulWidget {
  final Destination destination;
  const DetailScreen({super.key, required this.destination});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Future<void> openMap() async {
    final d = widget.destination;
    final url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${d.latitude},${d.longitude}');
    final ok = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible d\'ouvrir la carte')));
    }
  }

  Future<void> addReview() async {
    final review = await Navigator.push<Review>(
      context,
      MaterialPageRoute(
          builder: (_) => ReviewScreen(destination: widget.destination)),
    );
    if (review != null && mounted) {
      setState(() => widget.destination.reviews.add(review));
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    return Scaffold(
      appBar: AppBar(title: Text(d.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.asset(d.image, height: 220, fit: BoxFit.cover),
          const SizedBox(height: 12),
          Text(d.description),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: Icon(
                    d.isFavorite ? Icons.favorite : Icons.favorite_border),
                onPressed: () =>
                    setState(() => d.isFavorite = !d.isFavorite),
              ),
              TextButton(onPressed: openMap, child: const Text('Carte')),
              TextButton(
                onPressed: () => SharePlus.instance.share(
                    ShareParams(text: 'Découvrez ${d.name} : ${d.description}')),
                child: const Text('Partager'),
              ),
            ],
          ),
          ElevatedButton(
              onPressed: addReview, child: const Text('Donner un avis')),
          for (final r in d.reviews)
            ListTile(
              title: Text(r.comment),
              subtitle: Text(
                  'Note : ${r.rating}/3${r.recommended ? ' - Recommandé' : ''}'),
            ),
        ],
      ),
    );
  }
}