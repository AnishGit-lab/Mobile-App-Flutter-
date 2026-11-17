
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/dice_game.dart' as dice;

void main() {
  testWidgets('Dice Game loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const dice.MyApp());

    expect(find.text('Dice Game'), findsOneWidget);
    expect(find.text('Player 1'), findsOneWidget);
    expect(find.text('Player 2'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
  });
}
