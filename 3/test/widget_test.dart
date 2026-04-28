import 'package:btlt9_cau3/app/student_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('student app smoke test', (tester) async {
    await tester.pumpWidget(const StudentApp());
    expect(find.text('Bai 3 - Danh sach sinh vien'), findsOneWidget);
  });
}
