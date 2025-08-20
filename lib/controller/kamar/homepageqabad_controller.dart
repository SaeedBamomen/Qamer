import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:get/get.dart';

abstract class HomePageQabadController extends GetxController {
  goToQrScanner();
}

class HomePageQabadControllerImp extends HomePageQabadController {
  int acount = 20000;
  @override
  Future<void> goToQrScanner() async {
    try {
      FlutterBarcodeScanner.scanBarcode('#2A99CF', 'Cansol', true, ScanMode.QR)
          .then((value) => {
                if (value != null)
                  {Get.offNamed(AppRoutesName.successQr)}
                else
                  {Get.back()}
              });
    } catch (e) {}
  }
}
