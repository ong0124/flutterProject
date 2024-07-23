import 'package:app/helper/provider.dart';
import 'package:app/helper/validators.dart';
import 'package:app/shared/items/widgets.dart';
import 'package:app/shared/resources/colors.dart';
import 'package:app/shared/resources/fields.dart';
import 'package:app/shared/resources/styles.dart';
import 'package:app/utils/methods.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home_page/homepage.dart';
import '../register_page/signup.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({Key? key}) : super(key: key);

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  GlobalKey<FormState> key = GlobalKey();
  bool isSignIn = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: SizedBox(
        child: Column(
          children: [
            AppTextFields(
              hint: '请输入用户名',
              validator: (name) {
                return AppValidator.requiredField(name ?? '');
              },
            ),
            freev(),
            AppPassFields(
              validator: (pass) {
                return AppValidator.passFieldValidator(pass ?? '');
              },
            ),
            freev(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    // 弹出忘记密码的小弹窗
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        // 控制手机号和邮箱的输入值
                        TextEditingController phoneController = TextEditingController();
                        TextEditingController emailController = TextEditingController();

                        return AlertDialog(
                          title: Text("忘记密码"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextFormField(
                                controller: phoneController,
                                decoration: InputDecoration(
                                  labelText: '手机号',
                                ),
                                validator: (value) {
                                  // 在这里添加手机号的验证逻辑
                                  // 示例代码：return AppValidator.phoneValidator(value);
                                  return null; // 暂时不进行验证
                                },
                              ),
                              TextFormField(
                                controller: emailController,
                                decoration: InputDecoration(
                                  labelText: '邮箱',
                                ),
                                validator: (value) {
                                  // 在这里添加邮箱的验证逻辑
                                  // 示例代码：return AppValidator.emailValidator(value);
                                  return null; // 暂时不进行验证
                                },
                              ),
                              SizedBox(height: 10), // 添加一个间距
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    style: ButtonStyle(
                                      backgroundColor: MaterialStateProperty.all<Color>(Colors.blue), // 设置按钮的背景颜色为蓝色
                                    ),
                                    child: const Text('发送认证码',style: TextStyle(color: Colors.white),),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    style: ButtonStyle(
                                      backgroundColor: MaterialStateProperty.all<Color>(Colors.red), // 设置按钮的背景颜色为蓝色
                                    ),
                                    child: Text("关闭",style: TextStyle(color: Colors.white)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Text(
                    '忘记密码？',
                    style: AppStyles.links(),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // 点击注册时的操作
                    navigatePush(
                      context,
                      secondPage: ChangeNotifierProvider(
                        create: (context) => AppProvider(),
                        child: const SignUp(),
                      ),
                    );
                  },
                  child: Text(
                    '新人? 注册',
                    style: AppStyles.links(), // 这里可以定义链接样式
                  ),
                ),
              ],
            ),
            freev(v: 10),
            buttons(
              text: '登录',
              color: AppColors.third,
              onTap: () {
                if (key.currentState!.validate()) {
                  //go to Home page
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                }
              },
            ),
            freev(),
            GestureDetector(
              onTap: () {
                // 弹出忘记密码的小弹窗
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    TextEditingController phoneController = TextEditingController();
                    return AlertDialog(
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextFormField(
                            controller: phoneController,
                            decoration: const InputDecoration(
                              labelText: '手机号',
                            ),
                            validator: (value) {
                              return null; // 暂时不进行验证
                            },
                          ),
                          const SizedBox(height: 10), // 添加一个间距
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => HomePage()),
                                  );
                                },
                                style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all<Color>(Colors.blue), // 设置按钮的背景颜色为蓝色
                                ),
                                child: const Text('一键登录',style: TextStyle(color: Colors.white),),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all<Color>(Colors.red), // 设置按钮的背景颜色为蓝色
                                ),
                                child: Text("关闭",style: TextStyle(color: Colors.white)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: Text(
                '一键登录',
                style: AppStyles.links(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

