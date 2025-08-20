import 'package:e_commerc_marckt/controller/kamar/qr_generator_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrGenerator extends StatefulWidget {
  const QrGenerator({super.key});

  @override
  State<QrGenerator> createState() => _QrGeneratorState();
}

class _QrGeneratorState extends State<QrGenerator> {
  @override
  Widget build(BuildContext context) {
    QrGeneratorControllerImp controller = Get.put(QrGeneratorControllerImp());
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
                    color: (controller.acount <= 5000)
                        ? Colors.red
                        : Colors.white),
              ),
            ],
          ),
        ),
        body: Container(
          margin: EdgeInsets.only(
            top: Dimensions.height20 * 3,
          ),
          child: Container(
            height: Dimensions.height20 * 40,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Dimensions.radius30),
                    topRight: Radius.circular(Dimensions.radius30))),
            child: SingleChildScrollView(
              child: Container(
                margin: EdgeInsets.only(top: Dimensions.height10),
                padding: EdgeInsets.symmetric(horizontal: Dimensions.width30),
                child: SingleChildScrollView(
                    child: Column(
                  children: [
                    Text(
                      "Qr Code",
                      style: TextStyle(
                          fontSize: Dimensions.font26,
                          fontWeight: FontWeight.bold,
                          color: AppColor.iconColorForm),
                    ),
                    SizedBox(
                      height: Dimensions.height30 * 2.5,
                    ),
                    RepaintBoundary(
                      key: controller.globalKey,
                      child: Container(
                        color: Colors.white,
                        child: Center(
                            child: controller.qrData.isEmpty
                                ? Container(
                                    width: Dimensions.width30 * 10,
                                    height: Dimensions.height30 * 10,
                                    decoration: const BoxDecoration(
                                        color:
                                            Color.fromARGB(255, 159, 223, 216)),
                                  )
                                : QrImage(
                                    data: controller.qrData,
                                    version: QrVersions.auto,
                                    size: Dimensions.height30 * 10,
                                  )),
                      ),
                    ),
                    SizedBox(
                      height: Dimensions.height45,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: controller.qrInput,
                        decoration: InputDecoration(
                            hintText: "ادخل المبلغ",
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    Dimensions.radius15))),
                      ),
                    ),
                    SizedBox(
                      height: Dimensions.height20 * 4,
                    ),
                    FloatingActionButton(
                        child: const Icon(Icons.qr_code_2_outlined),
                        onPressed: () {
                          setState(() {
                            controller.changeDataVal();
                            controller.qrInput.clear();
                          });
                        })
                  ],
                )),
              ),
            ),
          ),
        ));
  }
}
