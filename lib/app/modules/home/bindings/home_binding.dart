import 'package:get/get.dart';

import '../../../core/network/dio_client.dart';
import '../../../data/remote/meal_remote_data_source.dart';
import '../../../data/repositories/meal_repository.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MealRepository(MealRemoteDataSource(DioClient().dio)), fenix: true);
    Get.lazyPut(() => HomeController(Get.find()));
  }
}
