import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/main.dart';

void main() {
  testWidgets('MyMovieList berhasil ditampilkan', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('MyMovieList'), findsOneWidget);
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Daftar Film'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });
}
