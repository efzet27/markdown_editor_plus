import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:markdown_editor_plus/markdown_editor_plus.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('Switch toggles the markdown toolbar', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MarkdownAutoPreview), findsOneWidget);
    expect(find.byType(MarkdownToolbar), findsNothing);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.byType(MarkdownToolbar), findsOneWidget);
  });
}
