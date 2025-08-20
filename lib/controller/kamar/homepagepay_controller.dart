import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:get/get.dart';

abstract class HomePagePayController extends GetxController {
  goToQrGenerator();
}

class HomePagePayControllerImp extends HomePagePayController {
  int acount = 20000;
  @override
  goToQrGenerator() {
    Get.offNamed(
      AppRoutesName.qrGenerator,
    );
  }
}
