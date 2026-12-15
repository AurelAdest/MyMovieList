import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/main.dart';

void main() {
  testWidgets('MyMovieList berhasil ditampilkan', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
