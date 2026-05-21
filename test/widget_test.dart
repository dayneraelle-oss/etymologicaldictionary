import 'package:flutter_test/flutter_test.dart';

import 'package:etymologicaldict/main.dart';

void main() {
  testWidgets('library home screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Etymological Dictionary'), findsOneWidget);
    expect(find.text('Explore word origins'), findsOneWidget);
    expect(find.text('Results'), findsOneWidget);
  });
}
