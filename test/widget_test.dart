import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:perdazero/main.dart';

void main() {
  testWidgets('App renders welcome screen, opens login and authenticates to Dashboard', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PerdaZeroApp());

    // Expect welcome screen
    expect(find.text('Entrar na Loja'), findsOneWidget);

    // Tap button to open login screen
    await tester.tap(find.text('Entrar na Loja'));
    await tester.pumpAndSettle();

    // Expect Login Screen
    expect(find.text('Bem-vindo de volta'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);

    // Tap Entrar with mock credentials pre-filled
    await tester.tap(find.widgetWithText(ElevatedButton, 'Entrar'));
    await tester.pumpAndSettle();

    // Expect Visão Geral on Web/Desktop Dashboard
    expect(find.text('Visão Geral'), findsWidgets);
    expect(find.text('Lotes por validade'), findsOneWidget);
  });
}
