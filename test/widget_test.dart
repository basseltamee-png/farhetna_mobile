import 'package:flutter_test/flutter_test.dart';
import 'package:farhetna_mobile/main.dart';

void main() {
  testWidgets('FARHETNA smoke test renders home and navigation tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FarhetnaApp());
    await tester.pumpAndSettle();

    // Verify FARHETNA title and hero text appear
    expect(find.text('FARHETNA'), findsOneWidget);
    expect(find.text('EVERYTHING AT ONE PLACE'), findsOneWidget);

    // Verify bottom navigation tabs exist
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}