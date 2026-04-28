import 'package:btlt9_cau1/app/todo_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('todo app smoke test', (tester) async {
    await tester.pumpWidget(const TodoApp());
    expect(find.text('Bai 1 - To-do List Firestore'), findsOneWidget);
  });
}
