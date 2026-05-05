import 'package:flutter_test/flutter_test.dart';
import 'package:foodies_app/app.dart';
import 'package:foodies_app/main.dart';

void main() {
  testWidgets('Splash screen loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const FoodiesApp());

    // Check if splash screen text appears
    expect(find.text('Cravings delivered in a click.'), findsOneWidget);
  });
}