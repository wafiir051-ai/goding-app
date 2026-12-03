import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../data/repositories/saved_repository.dart';
import '../controllers/detail_controller.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SavedRepository(FirebaseFirestore.instance), fenix: true);
    Get.lazyPut(() => DetailController(Get.find(), Get.find()));
  }
}
