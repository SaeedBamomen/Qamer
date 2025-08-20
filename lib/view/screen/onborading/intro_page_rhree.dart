import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class IntroPageThree extends StatelessWidget {
  const IntroPageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/onBord/mark.jpg"), fit: BoxFit.cover)),
      child: Column(
        children: [
          SizedBox(
            height: Dimensions.height20 * 4,
          ),
          Stack(
            children: [
              Center(
                child: Text(
                  "لا داعي الى الانترنت",
                  style: TextStyle(
                      fontSize: Dimensions.font20 + 5,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),

              // Text(
              //   " من خدماتنا الدفع و القبض",
              //   style: TextStyle(
              //       fontSize: Dimensions.font20, fontWeight: FontWeight.bold),
              // ),
            ],
          ),
          SizedBox(
            height: Dimensions.height45 * 12,
          ),
          Text(
            " يمكنك دفع او قبض الحساب من دون الحاجة الى استخدام الانترنت ",
            style: TextStyle(
                fontSize: Dimensions.font20 + 3,
                fontWeight: FontWeight.bold,
                color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
