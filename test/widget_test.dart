import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tuniguide/main.dart';
import 'package:tuniguide/widgets/destination_card.dart';
void main() {
  testWidgets("L'accueil affiche le titre et la question",
      (WidgetTester tester) async {
    await tester.pumpWidget(const TuniGuideApp());
    expect(find.text('TuniGuide'), findsOneWidget);
    expect(find.text('Où voulez-vous aller ?'), findsOneWidget);
  });
  testWidgets('La recherche filtre la grille', (WidgetTester tester) async {
    await tester.pumpWidget(const TuniGuideApp());
    await tester.enterText(find.byType(TextField), 'Djerba');
    await tester.pump();
    // Une seule carte reste affichée, et Douz a disparu.
    expect(find.byType(DestinationCard), findsOneWidget);
    expect(find.text('Douz'), findsNothing);
  });
}