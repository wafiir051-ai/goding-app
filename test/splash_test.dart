import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:limstore/app/core/services/auth_service.dart';
import 'package:limstore/app/modules/splash/splash_view.dart';
import 'package:limstore/app/routes/app_routes.dart';

void main() {
  for (final (loggedIn, expected) in [(false, 'halaman masuk'), (true, 'beranda')]) {
    testWidgets('setelah logo membuka $expected', (tester) async {
      Get.reset();
      Get.put(AuthService()).isLoggedIn.value = loggedIn;

      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: Routes.splash,
          getPages: [
            GetPage(name: Routes.splash, page: () => const SplashView()),
            GetPage(name: Routes.login, page: () => const Text('halaman masuk')),
            GetPage(name: Routes.home, page: () => const Text('beranda')),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(find.text(expected), findsOneWidget);
    });
  }
}
