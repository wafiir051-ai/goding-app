import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/core/services/auth_service.dart';
import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.put(AuthService(FirebaseAuth.instance), permanent: true);
  runApp(const LimStoreApp());
}

class LimStoreApp extends StatelessWidget {
  const LimStoreApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
    title: 'LimStore',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    initialRoute: Routes.home,
    getPages: AppPages.pages,
  );
}
