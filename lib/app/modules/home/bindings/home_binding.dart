import 'package:get/get.dart';

import '../../../core/network/dio_client.dart';
import '../../../data/local/tutorial_local_data_source.dart';
import '../../../data/remote/tutorial_remote_data_source.dart';
import '../../../data/repositories/tutorial_repository.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => TutorialRepository(TutorialRemoteDataSource(DioClient().dio), TutorialLocalDataSource()),
      fenix: true,
    );
    Get.lazyPut(() => HomeController(Get.find()));
  }
}
