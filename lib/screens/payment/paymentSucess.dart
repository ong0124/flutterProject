import 'package:flutter/material.dart';

class PaymentSuccessPage extends StatelessWidget {
  const PaymentSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              '支付成功',
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(width: 55.0), // 右侧额外的间距，根据需要调整
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start, // 改为 start 让内容靠顶部对齐
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 200.0),
            const Icon( // 移除 Padding widget，直接放 Icon
              Icons.check_circle,
              color: Colors.green,
              size: 70.0,
            ),
            const SizedBox(height: 10.0), // 添加一个小的 SizedBox 来调整图标与下方文本的间距
            const Text(
              '支付成功',
              style: TextStyle(fontSize: 20.0, color: Colors.black),
            ),
            // ... 其他元素 ...
            SizedBox(height: 60.0),
            SizedBox(
              width: 300.0, // 设置你想要的宽度
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  primary: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: const Text(
                  '返回',
                  style: TextStyle(fontSize: 17.0, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
void main() {
  runApp(MaterialApp(
    home: PaymentSuccessPage(),
  ));
}