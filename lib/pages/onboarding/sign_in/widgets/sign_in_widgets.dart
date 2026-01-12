import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ulearning_app/common/utils/app_colors.dart';
import 'package:ulearning_app/common/widgets/app_shadow.dart';
import 'package:ulearning_app/common/widgets/text_widget.dart';

/* preferedsize widget gives a height or space from the appabr downwards
*/

AppBar buildAppBar() {
  return AppBar(
    bottom: PreferredSize(
      preferredSize: Size.fromHeight(1),
      child: Container(
        color: Colors.red,
        height: 1,
      ),
    ),
    title: text16Normal(text: 'Login', color: AppColors.primaryText),
  );
}


Widget thirdPartyLogin() {
  return Container(
    margin: EdgeInsets.only(left: 80.w, right:80.w,top:40.h,bottom:20.h),
    child: Row(
      
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _loginButton('assets/icons/google.png'),
        _loginButton('assets/icons/apple.png'),
        _loginButton('assets/icons/facebook.png'),
      ]
    ),
  );
}


Widget _loginButton(String imagePath){
  return GestureDetector(
    onTap: (){},
    child: Container(
      width:40.w,
      height:40.h,
      child:Image.asset(imagePath),
      

  ));
}


Widget appTextField({String text =""}){
  return Container(
    padding: EdgeInsets.only(left: 25.w,right: 25.w),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text14Normal(text:text),
        Container(
          height: 50.h,
          width:325.w,
          decoration: appBoxDecorationTextField(),
          
        )



      ],
    )
  );
}