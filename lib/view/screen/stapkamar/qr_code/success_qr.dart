import 'package:e_commerc_marckt/controller/kamar/successqr_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/view/widget/auth/customebuttomauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessQr extends StatelessWidget {
  const SuccessQr({super.key});

  @override
  Widget build(BuildContext context) {
    SuccesseQrControllerImp controller = Get.put(SuccesseQrControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0.0,
        title: Text(
          "32".tr,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                color: AppColor.grey,
              ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(Dimensions.height15),
        child: Center(
          child: Column(children: [
            Icon(
              Icons.check_circle_outline,
              color: AppColor.primaryColoer,
              size: Dimensions.width20 * 10,
            ),
            SizedBox(
              height: Dimensions.height45,
            ),

            Text("62".tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: Dimensions.font26 + 5,
                  fontWeight: FontWeight.bold,
                )),
            //Text("...."),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: CustomebuttomAuth(
                text: "63".tr,
                onPressed: () {
                  //يمكن ارجعة الى الصفحة الرئسية
                  controller.goToHomePage();
                },
              ),
            ),
            SizedBox(
              height: Dimensions.height30 + 5,
            )
          ]),
        ),
      ),
    );
  }
}
