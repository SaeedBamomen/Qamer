import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class IntroPageTow extends StatefulWidget {
  const IntroPageTow({super.key});

  @override
  State<IntroPageTow> createState() => _IntroPageTowState();
}

class _IntroPageTowState extends State<IntroPageTow> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(
                "assets/onBord/alsda.jpg",
              ),
              fit: BoxFit.cover)),
      child: Column(
        children: [
          SizedBox(
            height: Dimensions.height20 * 3,
          ),
          Stack(
            children: [
              Center(
                child: Text("الحوالات ",
                    style: TextStyle(
                        fontSize: Dimensions.font20 + 5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ),

              // Text(
              //   " من خدماتنا ",
              //   style: TextStyle(
              //       fontSize: Dimensions.font20 + 2,
              //       fontWeight: FontWeight.bold),
              // ),
            ],
          ),
          SizedBox(
            height: Dimensions.height45 * 12,
          ),
          Text(
            " يمكنك ارسال حوالة من محفظتك الى اي محفظة اخرء من محفظات كمر ",
            style: TextStyle(
                fontSize: Dimensions.font20 + 2,
                fontWeight: FontWeight.bold,
                color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
