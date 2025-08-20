import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: non_constant_identifier_names
CheckToolIn(String title, String middleText, void Function()? onPressed) {
  Get.defaultDialog(title: title, middleText: middleText, actions: [
    ElevatedButton(onPressed: onPressed, child: Text("56".tr)),
  ]);
}
