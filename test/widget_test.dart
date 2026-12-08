import 'package:afri_business_ai/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Affiche AFRI BUSINESS AI et la navigation de Phase 3',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AfriBusinessApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('AFRI BUSINESS AI'), findsOneWidget);
    expect(find.text('Tableau de bord'), findsWidgets);
  });
}
