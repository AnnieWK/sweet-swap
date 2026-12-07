import 'package:flutter_test/flutter_test.dart';
import 'package:sweet_swap/main.dart';

void main() {
  testWidgets('Next button moves from the recipe to the news story',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SweetSwapApp());
    expect(find.text('Blackberry Popsicle'), findsOneWidget);

    await tester.ensureVisible(find.text('\u2192 Next Recipe'));
    await tester.tap(find.text('\u2192 Next Recipe'));
    await tester.pump();

    expect(find.text('Mount Fuji'), findsOneWidget);
  });
}
