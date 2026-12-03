import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:limstore/app/core/middleware/auth_middleware.dart';
import 'package:limstore/app/core/services/auth_service.dart';
import 'package:limstore/app/routes/app_routes.dart';

void main() {
  testWidgets('tamu dialihkan ke login dengan rute tujuan', (tester) async {
    Get.put(AuthService());
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: '/',
        getPages: [
          GetPage(name: '/', page: () => const SizedBox()),
          GetPage(name: Routes.saved, page: () => const Text('rahasia'), middlewares: [AuthMiddleware()]),
          GetPage(name: Routes.login, page: () => const Text('halaman login')),
        ],
      ),
    );
    Get.toNamed(Routes.saved);
    await tester.pumpAndSettle();
    expect(find.text('halaman login'), findsOneWidget);
    expect(Get.arguments, Routes.saved);
  });
}
