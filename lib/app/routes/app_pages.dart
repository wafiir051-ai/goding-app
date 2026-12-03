import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(name: Routes.home, page: () => const Scaffold(body: Center(child: Text('LimStore')))),
  ];
}
