import 'package:flutter_test/flutter_test.dart';
import 'package:joyno_media/main.dart';

void main() {
  testWidgets('App renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const JoynoMediaApp());
    expect(find.text('Get Started'), findsOneWidget);
  });
}
