import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/auth/bindings/auth_bindings.dart';
import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/register_view.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(name: Routes.home, page: () => const Scaffold(body: Center(child: Text('LimStore')))),
    GetPage(name: Routes.login, page: () => const LoginView(), binding: LoginBinding()),
    GetPage(name: Routes.register, page: () => const RegisterView(), binding: RegisterBinding()),
  ];
}
