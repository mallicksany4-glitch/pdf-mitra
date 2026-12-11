import 'package:flutter_test/flutter_test.dart';
import 'package:pdf_mitra/main.dart';

void main() {
  testWidgets('PDF Mitra home screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const PdfMitraApp());
    expect(find.text('PDF Mitra'), findsWidgets);
  });
}
