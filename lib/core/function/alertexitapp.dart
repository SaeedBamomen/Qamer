import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> alertExitApp() {
  Get.defaultDialog(title: "53".tr, middleText: "59".tr, actions: [
    ElevatedButton(
        onPressed: () {
          exit(0);
        },
        child: Text("57".tr)),
    ElevatedButton(
        onPressed: () {
          Get.back();
        },
        child: Text("58".tr))
  ]);
  return Future.value(true);
}
