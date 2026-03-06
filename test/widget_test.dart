import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app/main.dart';

void main() {
  testWidgets('Todo mockup renders key elements', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoMockupApp());

    expect(find.text('TO DO LIST'), findsOneWidget);
    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
