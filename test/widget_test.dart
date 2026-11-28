import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:motopedia/main.dart';
import 'package:motopedia/providers/moto_provider.dart';

void main() {
  testWidgets('MotoPedia menampilkan halaman utama', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => MotoProvider(),
        child: const MotoPediaApp(),
      ),
    );

    expect(find.text('MotoPedia'), findsOneWidget);
    expect(find.text('Motor Unggulan'), findsOneWidget);
  });
}