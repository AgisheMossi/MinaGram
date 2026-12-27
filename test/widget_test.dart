import 'package:flutter_test/flutter_test.dart';
import 'package:minagram/app.dart';

void main() {
  testWidgets('MinaGram démarre et affiche son écran de conversations',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MinaGramApp());

    expect(find.text('MinaGram'), findsOneWidget);
    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Vos conversations commencent ici'), findsOneWidget);
  });
}
