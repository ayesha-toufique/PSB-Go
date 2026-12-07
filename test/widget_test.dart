import 'package:flutter_test/flutter_test.dart';
import 'package:psb_go/main.dart';

void main() {
<<<<<<< HEAD
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PSBGoApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
=======
  testWidgets('PSB Go app starts', (tester) async {
    await tester.pumpWidget(const PSBGoApp());
    expect(find.byType(PSBGoApp), findsOneWidget);
>>>>>>> e265a217a00520d519de1b1436ad984523a003ae
  });
}