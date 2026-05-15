import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:proyect_2/shared/cafe_puro_app.dart';

void main() {
  testWidgets('shows cafe traceability dashboard', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pumpWidget(const CafePuroApp());

    expect(find.text('Cafe Puro'), findsWidgets);
    expect(
      find.text(
        'Demuestra que tu cafe es puro desde la finca hasta el comprador.',
      ),
      findsOneWidget,
    );
    expect(find.text('Ver ejemplo de lote'), findsOneWidget);
  });

  testWidgets('shows map and contact sections', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    await tester.pumpWidget(const CafePuroApp());

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1800));
    await tester.pumpAndSettle();

    expect(find.text('Quieres verificar tus lotes de cafe?'), findsOneWidget);
    expect(find.text('contacto@cafepuro.com'), findsOneWidget);
  });
}
