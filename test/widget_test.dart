import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_section8/main.dart';
import 'package:task_section8/models/weather.dart';
import 'package:task_section8/providers/providers.dart';

void main() {
  testWidgets('shows weather app controls', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          weatherProvider.overrideWith(
            (Ref ref) async => const Weather(
              temperature: 25,
              windSpeed: 10,
            ),
          ),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Live Weather'), findsOneWidget);
    expect(find.byIcon(Icons.refresh), findsOneWidget);
    expect(
      find.byWidgetPredicate((Widget widget) => widget is DropdownButton),
      findsOneWidget,
    );
  });
}
