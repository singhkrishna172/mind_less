import 'package:flutter_test/flutter_test.dart';
import 'package:mind_less/main.dart';

void main() {
  testWidgets('App builds smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MindlessApp());
    await tester.pump();
    expect(find.byType(MindlessApp), findsOneWidget);
  });
}
