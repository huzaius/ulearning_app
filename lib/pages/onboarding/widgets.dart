import 'package:flutter/material.dart';
import 'package:ulearning_app/common/utils/app_colors.dart';
import 'package:ulearning_app/common/widgets/app_shadow.dart';
import 'package:ulearning_app/common/widgets/text_widget.dart';
import 'package:ulearning_app/pages/onboarding/sign_in/sign_in.dart';

Widget appOnBoardingPage({
  PageController? controller,
  String imagePath = '',
  String title = '',
  String subtitle = '',
  int index = 0,
  BuildContext? context,
}) {
  return Column(
    children: [
      Image.asset(imagePath, fit: BoxFit.fitWidth),
      Container(
        margin: EdgeInsets.only(top: 15),
        child: text24Normal(text: title),
      ),
      Container(
        margin: EdgeInsets.only(top: 15),
        padding: EdgeInsets.only(left: 30, right: 30),
        child: text16Normal(text: subtitle),
      ),
      _nextButton(index, controller!, context! ),
    ],
  );
}

Widget _nextButton(int index, PageController controller, BuildContext context) {
  return GestureDetector(
    onTap: () {
      if (index < 3) {
        controller.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.linear,
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (BuildContext context) => SignIn()),
        );
      }
    },
    child: Container(
      width: 325,
      height: 50,
      margin: EdgeInsets.only(top: 100, left: 25, right: 25),
      decoration: appBoxShadow(),
      alignment: Alignment.center,
      
      child: text16Normal(text: index==3 ? 'Get Started' : 'Next', color: AppColors.primaryElementText),
    ),
  );
}
