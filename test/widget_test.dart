import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:proyect_2/shared/cafe_puro_app.dart';

void main() {
  testWidgets('shows cafe traceability dashboard', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pumpWidget(const CafePuroApp());

    expect(find.text('Sistema Biocentrico'), findsWidgets);
    expect(
      find.text(
        'Trazabilidad circular para que el cafe le rinda cuentas a la vida.',
      ),
      findsOneWidget,
    );
    expect(find.text('Ver flujo circular'), findsOneWidget);
  });

  testWidgets('shows map and contact sections', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pumpWidget(const CafePuroApp());

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1800));
    await tester.pumpAndSettle();

    expect(
      find.text('Quieres pilotear el sistema biocentrico?'),
      findsOneWidget,
    );
    expect(find.text('contacto@sistemabiocentrico.com'), findsOneWidget);
  });
}
