import 'package:afri_business_ai/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Redirige vers Connexion et permet la connexion en mode local',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AfriBusinessApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Connexion'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'entrepreneur@afribiz.africa',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'MotDePasse123',
    );

    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();

    expect(find.text('Tableau de bord'), findsWidgets);
  });
}
