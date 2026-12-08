import 'package:flutter/material.dart';
import '../models/review.dart';
import '../theme/app_theme.dart';

/// Affiche un avis : étoiles, mention « Recommandé » et commentaire.
class ReviewTile extends StatelessWidget {
  final Review review;

  const ReviewTile({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return Card(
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
                    i <= review.rating ? Icons.star : Icons.star_border,
                    color: AppColors.accent,
                    size: 20,
                  ),
                const Spacer(),
                if (review.recommended)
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
            Text(review.comment),
          ],
        ),
      ),
    );
  }
}