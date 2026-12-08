import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../models/review.dart';
class ReviewScreen extends StatefulWidget {
  final Destination destination;
  const ReviewScreen({super.key, required this.destination});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final controller = TextEditingController();
  int rating = 3;
  bool recommended = false;
  String? error;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void submit() {
    final comment = controller.text.trim();
    if (comment.isEmpty) {
      setState(() => error = 'Écrivez un commentaire');
      return;
    }
    Navigator.pop(context,
        Review(comment: comment, rating: rating, recommended: recommended));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Avis : ${widget.destination.name}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Votre commentaire',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Racontez votre visite…',
              errorText: error,
            ),
          ),
          const SizedBox(height: 20),
          Text('Votre note',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Card(
            child: RadioGroup<int>(
              groupValue: rating,
              onChanged: (value) => setState(() => rating = value!),
              child: const Column(
                children: [
                  RadioListTile<int>(value: 1, title: Text('Moyen')),
                  RadioListTile<int>(value: 2, title: Text('Bien')),
                  RadioListTile<int>(value: 3, title: Text('Excellent')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: CheckboxListTile(
              title: const Text('Je recommande'),
              value: recommended,
              onChanged: (value) =>
                  setState(() => recommended = value ?? false),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: submit,
            icon: const Icon(Icons.send),
            label: const Text('Envoyer'),
          ),
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler')),
        ],
      ),
    );
  }
}