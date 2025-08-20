import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class AppBoxSelect extends StatelessWidget {
  final Color colorbox;
  final String title;
  final IconData iconData;
  const AppBoxSelect(
      {super.key,
      required this.colorbox,
      required this.title,
      required this.iconData});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Dimensions.width10),
      padding: EdgeInsets.only(left: Dimensions.width20),
      width: Dimensions.width30 * 12,
      height: Dimensions.height20 * 8,
      decoration: BoxDecoration(
          color: colorbox,
          borderRadius: BorderRadius.circular(Dimensions.radius15),
          boxShadow: const [
            BoxShadow(
                offset: Offset(0, 5),
                color: Color.fromARGB(255, 141, 133, 133),
                spreadRadius: 1,
                blurRadius: 6)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration:
                BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: Icon(
              iconData,
              color: AppColor.iconColorForm,
            ),
          ),
          SizedBox(
            height: Dimensions.height10 - 2,
          ),
          Text(title.tr,
              style: TextStyle(
                  fontSize: Dimensions.font26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
        ],
      ),
    );
  }
}
