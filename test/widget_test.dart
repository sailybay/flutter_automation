import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_automation/main.dart'; // Ensure this points to the right package name

void main() {
  testWidgets('App displays CI/CD welcome message and current environment text', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title of the AppBar exists.
    expect(find.text('Flutter CI/CD App'), findsOneWidget);

    // Verify the central welcome text.
    expect(find.text('Welcome to AutoBuild'), findsOneWidget);

    // Verify that the environment text exists. By default in tests, appFlavor is null,
    // so it should fallback to 'DEFAULT (NO FLAVOR)' matching the uppercase formatting.
    expect(
      find.text('Current Environment: DEFAULT (NO FLAVOR)'),
      findsOneWidget,
    );

    // Verify that exactly one widget with a bottom descriptive text is rendered.
    expect(
      find.textContaining('This application is configured with GitHub Actions'),
      findsOneWidget,
    );
  });
}
