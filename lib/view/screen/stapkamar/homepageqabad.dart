import 'package:e_commerc_marckt/controller/kamar/homepageqabad_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/kamar/checktool_in.dart';
import 'package:e_commerc_marckt/view/widget/home_kamar/customeapptool.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePageQabad extends StatelessWidget {
  const HomePageQabad({super.key});

  @override
  Widget build(BuildContext context) {
    HomePageQabadControllerImp controller =
        Get.put(HomePageQabadControllerImp());
    return Scaffold(
      backgroundColor: AppColor.primaryColoer,
      appBar: AppBar(
        elevation: 0.1,
        backgroundColor: AppColor.primaryColoer,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "50".tr,
              style: TextStyle(
                  fontSize: Dimensions.font16, fontWeight: FontWeight.bold),
            ),
            Text(
              "${controller.acount}",
              style: TextStyle(
                  fontSize: Dimensions.font20,
                  fontWeight: FontWeight.bold,
                  color:
                      (controller.acount <= 500) ? Colors.red : Colors.white),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(
            top: Dimensions.height20 * 2, bottom: Dimensions.height30 * 2),
        child: Container(
          height: Dimensions.height20 * 40,
          width: double.infinity,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(Dimensions.radius30),
                  topRight: Radius.circular(Dimensions.radius30),
                  bottomLeft: Radius.circular(Dimensions.radius30),
                  bottomRight: Radius.circular(Dimensions.radius30))),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: Dimensions.height20,
                ),
                Text(
                  "51".tr,
                  style: TextStyle(
                      fontSize: Dimensions.font26,
                      fontWeight: FontWeight.bold,
                      color: AppColor.iconColorForm),
                ),
                Container(
                  margin: EdgeInsets.only(top: Dimensions.height45 * 2),
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.width30),
                  child: GridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    crossAxisSpacing: 40,
                    mainAxisSpacing: 30,
                    children: [
                      AppBoxTool(
                        onTap: () {
                          CheckToolIn("53".tr, "54".tr, () {
                            Get.back();
                          });
                        },
                        iconData: Icons.nfc_outlined,
                        colorTool: Colors.red,
                        nameTool: "NFC",
                      ),
                      AppBoxTool(
                        onTap: () {
                          CheckToolIn("53".tr, "55".tr, () {
                            controller.goToQrScanner();
                          });
                        },
                        iconData: Icons.qr_code_2,
                        colorTool: Colors.blue,
                        nameTool: "QrCode",
                      ),
                      AppBoxTool(
                        onTap: () {
                          CheckToolIn("53".tr, "54".tr, () {
                            Get.back();
                          });
                        },
                        iconData: Icons.bluetooth,
                        colorTool: Colors.orange,
                        nameTool: "Bluetooth",
                      ),
                      AppBoxTool(
                        onTap: () {
                          CheckToolIn("53".tr, "54".tr, () {
                            Get.back();
                          });
                        },
                        iconData: Icons.send_and_archive,
                        colorTool: Colors.green,
                        nameTool: "Transfer",
                      ),
                      SizedBox(
                        height: Dimensions.height20,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
