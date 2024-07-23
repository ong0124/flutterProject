import 'package:flutter/material.dart';
import 'package:app/screens/home_page/customerService/customerService.dart';


class customerService extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '智能客服',
      theme: ThemeData(
        primaryColor: const Color.fromRGBO(129, 92, 75, 1.0), // appbar部分背景颜色为棕色
      ),
      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(23), // 设置appbar的高度为50
          child: AppBar(
            backgroundColor: const Color.fromRGBO(129, 92, 75, 1.0), // 背景
            // 不放置任何内容
          ),
        ),
        body: Container(
          color: const Color.fromRGBO(234, 209, 201, 1.0), // body部分背景颜色
          padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0), // 内边距
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Color.fromRGBO(129, 92, 75, 1.0)), // 返回按钮
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 98), // 按钮与文本的间距
                  const Text(
                    '智能客服',
                    style: TextStyle(
                      color: Color.fromRGBO(129, 92, 75, 1.0),
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25), // 标题与内容的间距
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 16.0),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(245, 231, 227, 1.0), // 背景
                  borderRadius: BorderRadius.circular(12), // 圆角
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3), // 阴影位置
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '常见问题',
                      style: TextStyle(
                        color: Color.fromRGBO(129, 92, 75, 1.0),
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 18),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '1.如何切换账号登录',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '2.QQ在哪里登录',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '3.微信怎么登录',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '4.为什么会提示我多设备登录',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '5.为什么显示非法请求',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '6.2个孩子怎么登陆',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '7.超星号怎么登陆',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '8.如何登录学习通',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '9.两个人能用一个手机号吗',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // 点击事件处理
                      },
                      child: const Row(
                        children: [
                          Text(
                            '10.可以多终端登录吗',
                            style: TextStyle(
                              color: Color.fromRGBO(192, 149, 135, 1.0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromRGBO(192, 149, 135, 1.0),
                            size: 21,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 50),
                    const Text(
                      '问题还没有解决？',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 5),
                    InkWell(
                      onTap: () {
                        //此处跳转到客服2，但是出现了不会改的问题：使用不包含导航器的上下文请求的导航器操作。

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ChatScreen()),
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.only(left: 0),
                        child: Text(
                          '询问在线客服',
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
