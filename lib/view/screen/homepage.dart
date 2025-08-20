import 'package:e_commerc_marckt/controller/home_controller.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/view/widget/home_kamar/customeappboxselect.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());
    return GetBuilder<HomeControllerImp>(
        builder: (controller) => Scaffold(
              body: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(Dimensions.radius30))),
                    child: Container(
                      margin: EdgeInsets.only(
                          left: Dimensions.width20,
                          top: Dimensions.height45,
                          bottom: Dimensions.height10,
                          right: Dimensions.width20),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: Dimensions.radius30,
                            backgroundImage:
                                AssetImage("assets/image/Saeed.jpg"),
                          ),
                          SizedBox(
                            width: Dimensions.width10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("10".tr,
                                  style: TextStyle(
                                      fontSize: Dimensions.font20,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              Text("100".tr,
                                  style: TextStyle(
                                      fontSize: Dimensions.font16,
                                      color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(Dimensions.radius30),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: Dimensions.height20 * 4,
                        ),
                        GestureDetector(
                          onTap: () {
                            controller.goToDafaPage();
                          },
                          child: const AppBoxSelect(
                            title: "48",
                            iconData: Icons.paypal,
                            colorbox: Color.fromARGB(255, 90, 109, 216),
                          ),
                        ),
                        SizedBox(
                          height: Dimensions.height20 * 2,
                        ),
                        GestureDetector(
                          onTap: () {
                            controller.goToQaptPage();
                          },
                          child: const AppBoxSelect(
                            title: "49",
                            iconData: Icons.download,
                            colorbox: Color.fromARGB(255, 114, 197, 117),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )
        //  HandlingDataView(
        //   statusRequest: controller.statusRequest,
        //   widget:

        //     Container(
        //   margin: EdgeInsets.symmetric(
        //     horizontal: Dimensions.width15,
        //   ),
        //   child: ListView(
        //     children: [
        //       CustomeAppBar(
        //         titleAppBar: "Find Prodect",
        //         onPressedIcon: () {},
        //         onPressedSearch: () {},
        //       ),
        //     ],
        //   ),
        // ),
        );
    // );
  }
}
