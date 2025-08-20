import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class IntroPageOne extends StatelessWidget {
  const IntroPageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/onBord/masjd.jpg"), fit: BoxFit.cover)),
      child: Column(children: [
        SizedBox(
          height: Dimensions.height20 * 4,
        ),
        Stack(
          children: [
            Center(
              child: Text(
                " الأمــان و مؤثوقية",
                style: TextStyle(
                  fontSize: Dimensions.font20 + 5,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
        SizedBox(
          height: Dimensions.height45 * 12,
        ),
        Text(
          "مع محفظة كمر يمكنك تتبع حسابك في محفظتك في اي وقت ",
          style: TextStyle(
              fontSize: Dimensions.font20,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          textAlign: TextAlign.center,
        ),
      ]),
    );
  }
}
