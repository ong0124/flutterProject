import 'package:flutter/material.dart';
//消息弹窗
class NotificationPopup extends StatelessWidget {
  const NotificationPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 页面遮罩：使背景变暗
        Positioned.fill(
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
        ),
        // 弹窗
        Positioned(
          top: MediaQuery.of(context).size.height * 0.25,
          left: 20.0,
          right: 20.0,
          child: Container(
            height: MediaQuery.of(context).size.height * 0.4,
            width: MediaQuery.of(context).size.width * 0.4,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 图片占据上半部分，高度固定
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.24,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10.0),
                      topRight: Radius.circular(10.0),
                    ),
                    child: Image.asset(
                      'images/Home02.jpg',
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                // 减少这个 SizedBox 的高度，使下方内容更靠近图片
                const SizedBox(height: 10.0), // 您可以根据需要调整这个值
                // 标题
                const Text(
                  '—— 消息通知消息通知，消息通知 ——',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, // 将文字颜色设置为黑色
                  ),
                ),
                const SizedBox(height: 20.0),
                // 其他内容
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.notifications, size: 40.0, color: Colors.grey),
                        Text('通知', style: TextStyle(fontSize: 14.0, color: Colors.grey)), // 减小文本大小
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.event_available, size: 40.0, color: Colors.grey),
                        Text('活动', style: TextStyle(fontSize: 14.0, color: Colors.grey)), // 减小文本大小
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.message, size: 40.0, color: Colors.grey),
                        Text('消息', style: TextStyle(fontSize: 14.0, color: Colors.grey)), // 减小文本大小
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add_a_photo_outlined, size: 40.0, color: Colors.grey),
                        Text('拍照', style: TextStyle(fontSize: 14.0, color: Colors.grey)), // 减小文本大小
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        //关闭按钮
        Positioned(
            bottom: MediaQuery.of(context).size.height * 0.27,
            left: 20.0,
            right: 20.0,
            child:
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 30.0,
                height: 30.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent, // 设置背景颜色为透明
                  border: Border.all( // 添加白色边框
                    color: Colors.white,
                    width: 2.0, // 设置边框宽度
                  ),
                ),
                child: const Center(
                  child: Text(
                    '×',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.0,
                    ),
                  ),
                ),
              ),
            )
        ),
      ],
    );
  }
}

class NotificationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('消息弹窗测试'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return NotificationPopup();
              },
            );
          },
          child: const Text('点击触发弹窗'),
        ),
      ),
    );
  }
}
