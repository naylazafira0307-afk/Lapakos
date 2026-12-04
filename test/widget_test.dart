import 'package:flutter_test/flutter_test.dart';

import 'package:lapakos/main.dart';

void main() {
  testWidgets('Lapakos splash transitions to Home with 4 bottom navigation tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LapakosApp());

    // Splash screen menampilkan brand LAPAKOS
    expect(find.text('LAPAKOS'), findsOneWidget);
    expect(find.text('Lapaknya Anak Kos • Padang'), findsOneWidget);

    // Tunggu transisi splash screen (2 detik) + animasi selesai
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Halaman Beranda dan 4 menu BottomNavigationBar tampil
    expect(find.text('Halo, Anak Kos!'), findsOneWidget);
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Katalog'), findsOneWidget);
    expect(find.text('Keranjang'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);

    // Kategori produk tampil
    expect(find.text('Elektronik'), findsOneWidget);
    expect(find.text('Kamar'), findsOneWidget);
    expect(find.text('Sepatu'), findsOneWidget);
    expect(find.text('Pakaian'), findsOneWidget);
  });
}
