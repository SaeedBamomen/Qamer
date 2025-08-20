import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class IntroPageZero extends StatelessWidget {
  const IntroPageZero({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/onBord/qwaz.jpg"), fit: BoxFit.cover)),
      child: Column(
        children: [
          SizedBox(
            height: Dimensions.height20 * 4,
          ),
          Stack(
            children: [
              // Text(" كمر",
              //     style: TextStyle(
              //         fontSize: Dimensions.font20 + 4,
              //         fontWeight: FontWeight.bold,
              //         color: Colors.green)),
              Text(
                " مرحباً بكم في محفظة كـمر  ",
                style: TextStyle(
                    fontSize: Dimensions.font20 + 2,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
              Container(
                  height: Dimensions.height45,
                  width: Dimensions.width30 * 10,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(Dimensions.radius30),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 2,
                        spreadRadius: 3,
                        offset: Offset(
                          0,
                          5,
                        ),
                        color: Colors.black.withOpacity(0.1),
                      )
                    ],
                  ))
            ],
          ),
          SizedBox(
            height: Dimensions.height45 * 11,
          ),
          Text(
            ".وهي توفر العديد من الخدمات التي تسهل الحياة اليومية في المجتمع",
            style: TextStyle(
              fontSize: Dimensions.font20 + 4,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
