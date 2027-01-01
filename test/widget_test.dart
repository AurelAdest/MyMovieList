import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mymovielist/main.dart';
import 'package:mymovielist/pages/home_page.dart';
import 'package:mymovielist/pages/locations_page.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('MyApp renders without MaterialLocalizations errors', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(HomePage), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Daftar Film'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('TAMBAH'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Film'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('BATAL'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan'));
    await tester.pump();
    expect(tester.takeException(), isNull);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fitur'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lokasi Film'));
    await tester.pumpAndSettle();
    expect(find.byType(LocationsPage), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
