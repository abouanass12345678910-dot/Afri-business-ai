import 'package:afri_business_ai/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Affiche le titre et le montant formaté en FCFA',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AfriBusinessApp(),
      ),
    );

    expect(find.text('AFRI BUSINESS AI'), findsOneWidget);
    expect(find.text('Exemple montant : 2\u202f000 FCFA'), findsOneWidget);
  });
}
