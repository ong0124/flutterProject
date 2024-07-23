import 'package:app/layout/layout.dart';
import 'package:app/shared/resources/colors.dart';
import 'package:flutter/material.dart';

import 'login_body.dart';

class Login extends StatelessWidget {
  const Login({Key? key});

  @override
  Widget build(BuildContext context) {
    return AppLayOut(
      header: '登录',
      dis: '欢迎回来....',
      fields: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.all(20),
        child: const LoginBody(),
      ), logo: "images/2X/AppLogo.png",
    );
  }
}
