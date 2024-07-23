import 'package:app/shared/items/widgets.dart';
import 'package:app/shared/resources/styles.dart';
import 'package:flutter/material.dart';

class AppLayOut extends StatelessWidget {
  const AppLayOut(
      {super.key,
      this.leading,
      required this.header,
      required this.dis,
      this.fields, required this.logo});

  final Widget? leading, fields;
  final String header, dis, logo;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: leading,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Logo above header
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    logo,
                    width: 120, // Adjust size as needed
                    height: 120, // Adjust size as needed
                    fit: BoxFit.fill,
                  ),
                ],
              ),
              // page header
              Column(
                children: [
                  Row(
                    children: [
                      Text(
                        header,
                        style: AppStyles.large(),
                      ),
                    ],
                  ),
                  freev(v: 5),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      child: Text(
                        dis,
                        style: AppStyles.light(),
                      ),
                    ),
                  ),
                ],
              ),
              freev(v: 45),
              //fields
              fields ?? const SizedBox(),
              freev(v: 45),
              //bottom
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      line(context),
                      freeh(h: 10),
                      Text(
                        'Or',
                        style: AppStyles.light(),
                      ),
                      freeh(h: 10),
                      line(context),
                    ],
                  ),
                  freev(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      box('images/Wechat_logo.png'),
                      box('images/QQ_logo.png'),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
Widget box(String image) {
  return Image.asset(
    image,
    width: 50,
    height: 50,
    fit: BoxFit.contain, // 根据需要调整fit属性值
  );
}

