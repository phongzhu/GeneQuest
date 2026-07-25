import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genequest/app.dart';
import 'package:genequest/screens/login_screen.dart';
import 'package:genequest/utils/inheritance_calculator.dart';
import 'package:genequest/utils/punnett_calculator.dart';

void main() {
  testWidgets('splash screen opens then shows login', (tester) async {
    await tester.pumpWidget(const GeneQuestApp());
    expect(find.bySemanticsLabel('GeneQuest is initializing'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 5600));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('GeneQuest'), findsWidgets);
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });
  test('calculates Bb cross correctly', () {
    final result = calculatePunnett('Bb', 'Bb');
    expect(result.genotypes['BB'], 25);
    expect(result.genotypes['Bb'], 50);
    expect(result.genotypes['bb'], 25);
    expect(result.phenotypes['Recessive trait'], 25);
  });

  test('calculates codominant ABO outcomes correctly', () {
    final result = calculateAboCross(['Iᴬ', 'i'], ['Iᴮ', 'i']);
    expect(result.genotypes['IᴬIᴮ'], 25);
    expect(result.phenotypes['Type A'], 25);
    expect(result.phenotypes['Type B'], 25);
    expect(result.phenotypes['Type AB'], 25);
    expect(result.phenotypes['Type O'], 25);
  });

  test('separates carrier and affected condition outcomes', () {
    final result = calculateConditionCross('Nn', 'Nn');
    expect(result.phenotypes['Unaffected, not a carrier'], 25);
    expect(result.phenotypes['Carrier'], 50);
    expect(result.phenotypes['Affected in this model'], 25);
  });

  testWidgets('filled credentials route to admin workspace', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.enterText(
      find.byKey(const Key('emailField')),
      'admin@genequest.test',
    );
    await tester.enterText(find.byKey(const Key('passwordField')), 'admin');
    await tester.tap(find.widgetWithText(FilledButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.text('GeneQuest Admin'), findsOneWidget);
    expect(find.text('Content overview'), findsOneWidget);
  });
}
