import 'package:app/layout/layout.dart';
import 'package:app/shared/resources/colors.dart';
import 'package:app/utils/methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'signup_body.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayOut(
      leading: IconButton(
          onPressed: () {
            navigatePop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.forth,
            size: 20,
          )),
      header: '注册',
      dis:
          '欢迎来到宠宝软件',
      logo: "images/2X/AppLogo.png",
      fields: const SignUpBody(),
    );
  }
}
