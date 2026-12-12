import 'package:flutter_test/flutter_test.dart';
import 'package:mtl_silver/main.dart';

void main() {
  testWidgets('Login page shows and opens dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const AdminApp());

    expect(find.text('Admin Login'), findsOneWidget);

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsWidgets);
  });
}