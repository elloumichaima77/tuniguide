import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/destination.dart';
import '../models/review.dart';
import '../theme/app_theme.dart';
import '../widgets/action_button.dart';
import '../widgets/category_badge.dart';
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
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(d.image,
                height: 240, width: double.infinity, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  d.name,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                ),
              ),
              CategoryBadge(category: d.category),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            d.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ActionButton(
                    icon: d.isFavorite ? Icons.favorite : Icons.favorite_border,
                    label: 'Favori',
                    color: AppColors.heart,
                    onTap: () => setState(() => d.isFavorite = !d.isFavorite),
                  ),
                  ActionButton(
                    icon: Icons.map_outlined,
                    label: 'Carte',
                    color: AppColors.primary,
                    onTap: openMap,
                  ),
                  ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Partager',
                    color: AppColors.accent,
                    onTap: () => SharePlus.instance.share(ShareParams(
                        text: 'Découvrez ${d.name} : ${d.description}')),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: addReview,
            icon: const Icon(Icons.rate_review_outlined),
            label: const Text('Donner un avis'),
          ),
          const SizedBox(height: 20),
          Text(
            'Avis (${d.reviews.length})',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (d.reviews.isEmpty)
            const Text('Aucun avis pour le moment. Soyez le premier !'),
          for (final r in d.reviews)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        for (var i = 1; i <= 3; i++)
                          Icon(
                            i <= r.rating ? Icons.star : Icons.star_border,
                            color: AppColors.accent,
                            size: 20,
                          ),
                        const Spacer(),
                        if (r.recommended)
                          const Text(
                            'Recommandé',
                            style: TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(r.comment),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}