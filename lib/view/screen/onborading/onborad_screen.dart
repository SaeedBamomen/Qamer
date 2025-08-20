import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:e_commerc_marckt/view/screen/onborading/intro_page_one.dart';
import 'package:e_commerc_marckt/view/screen/onborading/intro_page_rhree.dart';
import 'package:e_commerc_marckt/view/screen/onborading/intro_page_tow.dart';
import 'package:e_commerc_marckt/view/screen/onborading/intro_page_zero.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoradScreen extends StatefulWidget {
  const OnBoradScreen({super.key});

  @override
  State<OnBoradScreen> createState() => _OnBoradScreenState();
}

class _OnBoradScreenState extends State<OnBoradScreen> {
  final PageController _pageController = PageController();

  bool onLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                onLastPage = (index == 3);
              });
            },
            children: const [
              IntroPageZero(),
              IntroPageOne(),
              IntroPageTow(),
              IntroPageThree()
            ],
          ),
          Container(
              alignment: const Alignment(0, 0.90),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _pageController.jumpToPage(3);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green, // Background color
                    ),
                    icon: const Icon(Icons.next_plan_outlined),
                    label: const Text("تخطي"),
                  ),
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: 4,
                  ),
                  onLastPage
                      ? GestureDetector(
                          onTap: () {
                            Get.offNamed(
                              AppRoutesName.login,
                            );
                          },
                          child: const Text(
                            "التالي",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green),
                          ))
                      : ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              _pageController.nextPage(
                                  duration: const Duration(milliseconds: 900),
                                  curve: Curves.easeIn);
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green, // Background color
                          ),
                          icon: const Icon(Icons.navigate_next_outlined),
                          label: const Text(
                            "التالي",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        )
                ],
              ))
        ],
      ),
    );
  }
}
