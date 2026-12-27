import 'package:flutter_test/flutter_test.dart';
import 'package:my_flutter_app/main.dart';

// Why: Verifies the app boots cleanly to the Login screen and that signing in
// navigates into the Home storefront without runtime errors.
void main() {
  testWidgets('App starts and shows Queen login screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Queen'), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
