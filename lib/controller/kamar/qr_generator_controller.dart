import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class QrGeneratorController extends GetxController {
  changeDataVal();
}

class QrGeneratorControllerImp extends QrGeneratorController {
  late TextEditingController qrInput;
  final GlobalKey globalKey = GlobalKey();
  String qrData = "";
  int acount = 20000;
  @override
  void onInit() {
    qrInput = TextEditingController();
    super.onInit();
  }

  @override
  changeDataVal() {
    if (qrInput.text != "") {
      qrData = qrInput.toString();
      acount = (acount) - int.parse(qrInput.text);
      update();
    }
  }
}
