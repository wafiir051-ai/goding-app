import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:limstore/app/core/services/online_translator.dart';
import 'package:limstore/app/core/services/translation_service.dart';
import 'package:limstore/app/core/widgets/translated.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Fake extends OnlineTranslator {
  @override
  Future<String> translate(String text, String from, String to) async =>
      text.split('\n').map((line) => '$to:$line').join('\n');
}

void main() {
  testWidgets('memilih bahasa mengubah menu dan konten, lalu bisa kembali', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    SharedPreferences.setMockInitialValues({});
    final service = Get.put(TranslationService(await SharedPreferences.getInstance(), online: _Fake()));
    await tester.pumpWidget(
      GetMaterialApp(
        home: Builder(
          builder: (_) => Column(
            children: [
              Text('Coba Lagi'.t),
              Translated('Hello', builder: Text.new),
            ],
          ),
        ),
      ),
    );

    Future<void> apply(String code) async {
      final done = service.select(code);
      await tester.pumpAndSettle();
      await done;
      await tester.pumpAndSettle();
    }

    await apply('ja');
    expect(find.text('ja:Coba Lagi'), findsOneWidget);
    expect(find.text('ja:Hello'), findsOneWidget);

    await apply('en');
    expect(find.text('en:Coba Lagi'), findsOneWidget);
    expect(find.text('en:Hello'), findsOneWidget);

    await apply('');
    expect(find.text('Coba Lagi'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });
}
