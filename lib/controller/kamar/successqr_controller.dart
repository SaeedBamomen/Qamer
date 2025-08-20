import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:get/get.dart';

abstract class SuccesseQrController extends GetxController {
  goToHomePage();
}

class SuccesseQrControllerImp extends SuccesseQrController {
  @override
  goToHomePage() {
    Get.offAllNamed(
      AppRoutesName.homePage,
    );
  }
}
