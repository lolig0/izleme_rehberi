import 'package:flutter_test/flutter_test.dart';
import 'package:izleme_rehberi/main.dart';

void main() {
  testWidgets('Ana sayfa açılır', (tester) async {
    await tester.pumpWidget(const FilmDolabiApp());
    expect(find.text('Yıldızlararası'), findsOneWidget);
  });
}
