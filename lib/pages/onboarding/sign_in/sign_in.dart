import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ulearning_app/common/widgets/text_widget.dart';
import 'package:ulearning_app/pages/onboarding/sign_in/widgets/sign_in_widgets.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SafeArea(
        child: Scaffold(
          appBar: buildAppBar(),
          backgroundColor: Colors.white,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //third party login buttons
              thirdPartyLogin(),

              //more login options
              Center(child: text14Normal(text: "Or use your email account to login")),
              SizedBox(height: 50.h),
              
              //email textbox
              appTextField( text: 'Email'),
              SizedBox(height: 20.h),

              //password textbox
              appTextField( text: 'Password'),
              SizedBox(height: 20.h)
            ]
          ),
        ),
      ),
    );
  }
}
