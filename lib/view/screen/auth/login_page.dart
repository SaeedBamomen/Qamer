import 'package:e_commerc_marckt/controller/auth/login_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/alertexitapp.dart';
import 'package:e_commerc_marckt/core/function/validationinput.dart';
import 'package:e_commerc_marckt/view/widget/auth/customebuttomauth.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometextbody.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometexttitle.dart';
import 'package:e_commerc_marckt/view/widget/auth/custumtextfeld.dart';
import 'package:e_commerc_marckt/view/widget/auth/textsigup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0.0,
        title: Text(
          "9".tr,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                color: AppColor.grey,
              ),
        ),
      ),
      body: WillPopScope(
          onWillPop: alertExitApp,
          child: GetBuilder<LoginControllerImp>(
            builder: (controller) =>
                //HandlingDataViewRequst(
                //       statusRequest: controller.statusRequest,
                //       widget:
                Container(
              padding: EdgeInsets.symmetric(
                  vertical: Dimensions.height20,
                  horizontal: Dimensions.width30),
              child: Form(
                key: controller.formstate,
                child: ListView(children: [
                  // //////////////////////////////
                  //LogoAuth(),
                  CustomeTextTitle(
                    textTitle: "10".tr,
                  ),
                  SizedBox(
                    height: Dimensions.height10,
                  ),
                  CustomeTextBody(
                    textBody: "11".tr,
                  ),
                  SizedBox(
                    height: Dimensions.height20,
                  ),
                  CustomTextField(
                    isNumber: true,
                    valid: (val) {
                      return VaildationInput(val!, 8, 20, "phone");
                    },
                    labelText: "21".tr,
                    hintText: "22".tr,
                    iconData: Icons.phone_outlined,
                    myController: controller.phone,
                  ),

                  CustomTextField(
                      obscureText: controller.isshowpassword,
                      onTapIcon: () {
                        controller.showPassword();
                      },
                      isNumber: false,
                      valid: (val) {
                        return VaildationInput(val!, 5, 30, "password");
                      },
                      labelText: "19".tr,
                      hintText: "13".tr,
                      iconData: Icons.lock_outlined,
                      myController: controller.password),

                  InkWell(
                    onTap: () {
                      controller.goToForgetPassword();
                    },
                    child: Text(
                      "14".tr,
                      textAlign: TextAlign.end,
                    ),
                  ),

                  CustomebuttomAuth(
                    text: "9".tr,
                    onPressed: () {
                      controller.login();
                    },
                  ),
                  SizedBox(
                    height: Dimensions.height30,
                  ),

                  TextSigUpOrSignIn(
                      textOne: "16".tr,
                      textTow: "17".tr,
                      onTap: () {
                        controller.goToSignUp();
                      }),
                ]),
              ),
            ),
          )),
    );
    //);
  }
}
