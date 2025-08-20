import 'package:e_commerc_marckt/core/class/statusrequest.dart';
import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:get/get.dart';

abstract class VerfiyCodeSignUpController extends GetxController {
  checkCode();
  goToSuccessSignUp();
}

class VerfiyCodeSignUpControllerImp extends VerfiyCodeSignUpController {
  // VerfiyCodeSignUpData verfiycodeSignUpData = VerfiyCodeSignUpData(Get.find());
  String? email;
  StatusRequest statusRequest = StatusRequest.none;

  @override
  goToSuccessSignUp() {
    Get.offNamed(AppRoutesName.successeSignUp);
    //   statusRequest = StatusRequest.loading;
    //   update();
    //   var response =
    //       await verfiycodeSignUpData.postData(email!, verificationCode);
    //   statusRequest = handlingData(response);
    //   print("======================================$response nani");
    //   if (StatusRequest.success == statusRequest) {
    //     if (response['status'] == "success") {
    //       // data.addAll(response['data']);
    //       Get.offNamed(AppRoutesName.successeSignUp);
    //     } else {
    //       Get.defaultDialog(title: "Woring", middleText: "verfiyCode Not Corect");
    //       statusRequest = StatusRequest.failure;
    //     }
    //   }
    //   update();
  }

  @override
  void onInit() {
    //email = Get.arguments['email'];
    super.onInit();
  }

  @override
  checkCode() {}
}
