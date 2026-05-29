import 'package:flutter_test/flutter_test.dart';
import 'package:food_delivery_app/main.dart';

void main() {
  testWidgets('App loads splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FoodDeliveryApp());
    expect(find.text('FoodieGo'), findsOneWidget);
  });
}
