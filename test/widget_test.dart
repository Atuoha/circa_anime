import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:circa_anime/main.dart';

void main() {
  testWidgets('CircaAnime loads', (WidgetTester tester) async {
    await tester.pumpWidget(const CircaAnime());
    expect(find.text('Membership'), findsOneWidget);
  });
}
