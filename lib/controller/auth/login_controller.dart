import 'package:e_commerc_marckt/core/class/statusrequest.dart';
import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:e_commerc_marckt/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController phone;
  late TextEditingController email;
  late TextEditingController password;
  bool isshowpassword = true;

  MySrvices mySrvices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  //LogInData loginData = LogInData(Get.find());
  showPassword() {
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }

  @override
  login() {
    if (formstate.currentState!.validate()) {
      Get.offNamed(AppRoutesName.homePage);
    }
    //     statusRequest = StatusRequest.loading;
    //     update();
    //     var response = await loginData.postData(email.text, password.text);
    //     statusRequest = handlingData(response);
    //     print("======================================$response nani");
    //     if (StatusRequest.success == statusRequest) {
    //       if (response['status'] == "success") {
    //         //  data.addAll(response['data']);
    //         mySrvices.sharedPreference
    //             .setString("id", response['data']['users_id']);
    //         mySrvices.sharedPreference
    //             .setString("username", response['data']['users_name']);
    //         mySrvices.sharedPreference
    //             .setString("email", response['data']['users_email']);
    //         mySrvices.sharedPreference
    //             .setString("phone", response['data']['users_phone']);
    //         mySrvices.sharedPreference.setString("step", "2");
    //         Get.offNamed(AppRoutesName.homePage);
    //       } else {
    //         Get.defaultDialog(
    //             title: "Woring", middleText: "The Password Or Email Not Exists");
    //         statusRequest = StatusRequest.failure;
    //       }
    //     }
    //     update();
    //   } else {
    //     print(" not Valid");
    //   }
  }

  @override
  goToSignUp() {
    Get.offNamed(AppRoutesName.signUp);
  }

  @override
  void onInit() {
    phone = TextEditingController();
    email = TextEditingController();
    password = TextEditingController();

    super.onInit();
  }

  @override
  void dispose() {
    //email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  goToForgetPassword() {
    Get.offNamed(AppRoutesName.forgetPassword);
  }
}
