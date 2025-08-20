import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class AppBoxTool extends StatelessWidget {
  final IconData iconData;
  final Color colorTool;
  final String nameTool;
  final void Function()? onTap;
  const AppBoxTool({
    super.key,
    required this.iconData,
    required this.colorTool,
    required this.nameTool,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(Dimensions.radius15 - 5),
            boxShadow: const [
              BoxShadow(
                  offset: Offset(0, 5),
                  color: Color.fromARGB(255, 179, 172, 172),
                  spreadRadius: 2,
                  blurRadius: 5)
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.height10),
              decoration:
                  BoxDecoration(color: colorTool, shape: BoxShape.circle),
              child: Icon(
                iconData,
                color: Colors.white,
              ),
            ),
            SizedBox(
              height: Dimensions.height10,
            ),
            Text(
              nameTool,
              style: TextStyle(
                fontSize: Dimensions.font16 + 2,
              ),
            )
          ],
        ),
      ),
    );
  }
}
