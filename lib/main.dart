import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/core/services/auth_service.dart';
import 'app/core/services/theme_service.dart';
import 'app/core/services/translation_service.dart';
import 'app/core/theme/app_theme.dart';
import 'app/data/local/tutorial_local_data_source.dart';
import 'app/data/models/tutorial_model.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.put(AuthService(FirebaseAuth.instance), permanent: true);
  await Hive.initFlutter();
  Hive.registerAdapter(TutorialAdapter());
  await TutorialLocalDataSource.open();
  final prefs = await SharedPreferences.getInstance();
  Get.put(ThemeService(prefs), permanent: true);
  final translation = Get.put(TranslationService(prefs), permanent: true);
  runApp(const GodingApp());
  translation.downloadAllOnce();
  if (translation.language.value.isNotEmpty) {
    translation.select(translation.language.value).catchError((_) {});
  }
}

class GodingApp extends StatelessWidget {
  const GodingApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
    title: 'Goding',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: ThemeService.to.mode,
    initialRoute: Routes.splash,
    getPages: AppPages.pages,
  );
}
