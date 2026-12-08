import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../theme/app_theme.dart';
import 'category_badge.dart';
/// Carte d'une destination sur l'écran d'accueil.
/// Le GestureDetector reconnaît trois gestes : appui, double appui, appui long.
class DestinationCard extends StatelessWidget {
  final Destination destination;
  final VoidCallback onTap;
  final VoidCallback onDoubleTap;
  final VoidCallback onLongPress;

  const DestinationCard({
    super.key,
    required this.destination,
    required this.onTap,
    required this.onDoubleTap,
    required this.onLongPress,
  });

@override
Widget build(BuildContext context) {
  return GestureDetector(
    onTap: onTap,
    onDoubleTap: onDoubleTap,
    onLongPress: onLongPress,
    child: Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        fit: StackFit.expand,
        children: [
// 1. La photo occupe toute la carte.
          Image.asset(destination.image, fit: BoxFit.cover),
// 2. Un dégradé sombre en bas pour que le texte blanc soit lisible.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xDD0A2A3C)],
                ),
            ),
         ),
// 3. Le nom et la catégorie, en bas à gauche.
        Positioned(
          left: 12,
          right: 12,
          bottom: 12,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                destination.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              CategoryBadge(category: destination.category),
            ],
          ),
        ),
// 4. Le coeur de favori, en haut à droite.
        Positioned(
          top: 10,
          right: 10,
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white,
            child: Icon(
              destination.isFavorite
              ? Icons.favorite
              : Icons.favorite_border,
              size: 20,
              color: AppColors.heart,
            ),
           ),
         ),
       ],
     ),
   ),
  );
 }
}