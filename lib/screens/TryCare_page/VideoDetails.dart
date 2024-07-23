import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../bottom/shoppingCart/ShoppingCartPage.dart';


class VideoDetailsPage extends StatefulWidget {
  final String name;
  final String Description;
  final String videoUrl;

  const VideoDetailsPage({
    required this.name,
    required this.Description,
    required this.videoUrl,
    Key? key,
  }) : super(key: key);

  @override
  _VideoDetailsPageState createState() => _VideoDetailsPageState();
}

class _VideoDetailsPageState extends State<VideoDetailsPage> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(
        widget.videoUrl) // Initialize with the first video URL
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromRGBO(234, 209, 201, 1.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 20.0),
                child: Card(
                  color: const Color.fromRGBO(245, 231, 227, 1.0),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8.0),
                      bottomRight: Radius.circular(8.0),
                    ),
                  ),
                  elevation: 2.0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: MediaQuery
                                .of(context)
                                .size
                                .height,
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            child: AspectRatio(
                              aspectRatio: _controller.value.aspectRatio,
                              child: VideoPlayer(_controller),
                            ),
                          ),
                          Positioned(
                            top: 10.0,
                            left: 10.0,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.3),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                            ),
                          ),
                          Positioned.fill(
                            child: Center(
                              child: IconButton(
                                icon: Icon(
                                  _controller.value.isPlaying
                                      ? Icons.pause
                                      : Icons.play_arrow,
                                  color: Colors.white,
                                  size: 48,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _controller.value.isPlaying
                                        ? _controller.pause()
                                        : _controller.play();
                                  });
                                },
                              ),
                            ),
                          ), // Add other positioned widgets here
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                            14.0, 16.0, 16.0, 0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              widget.name,
                              style: const TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            Text(
                              widget.Description,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30.0),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 84.0, // 设置底部导航栏的高度
        decoration: BoxDecoration(
          color: const Color.fromRGBO(129, 92, 75, 1.0), // 底部背景颜色
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // 将按钮放置在两端
          children: [
            //电话按钮
            SizedBox( // 调整左边距离
              width: 80.0,
              child: ElevatedButton(
                onPressed: () {
                  // 点击电话按钮的功能
                },
                style: ElevatedButton.styleFrom(
                  primary: const Color.fromRGBO(129, 92, 75, 1.0), // 按钮背景色
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // 圆角
                  ),
                ),
                child: const Column( // 将图标和文本放在一个垂直布局中
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.phone_in_talk_outlined,
                      color: Color.fromRGBO(238, 214, 170, 1.0),
                      size: 40,
                    ),
                    Text(
                      '电话',
                      style: TextStyle(
                        color: Color.fromRGBO(238, 214, 170, 1.0),
                        fontSize: 15.0,
                        fontWeight: FontWeight.bold, // 文本加粗
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // 在线咨询按钮
            Expanded( // 增加在线咨询按钮的宽度，使其填充剩余空间
              child: ElevatedButton(
                onPressed: () {
                  _showDateTimePicker(context);
                },
                style: ElevatedButton.styleFrom(
                  primary: const Color.fromRGBO(238, 214, 170, 1.0), // 按钮背景色
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0), // 圆角
                  ),
                ),
                child: const Text(
                  '开始试养',
                  style: TextStyle(
                    color: Color.fromRGBO(129, 92, 75, 1.0), // 文本颜色
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold, // 文本加粗
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20.0), // 调整右边距离
          ],
        ),
      ),
    );
  }
}

void _showDateTimePicker(BuildContext context) {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text('选择日期和时间'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 添加日期选择器
                ElevatedButton(
                  onPressed: () {
                    showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(DateTime.now().year + 1),
                    ).then((value) {
                      if (value != null) {
                        setState(() {
                          selectedDate = value;
                        });
                      }
                    });
                  },
                  child: Text(selectedDate != null
                      ? '已选择日期：${selectedDate!.toString().split(' ')[0]}'
                      : '选择日期'),
                ),
                SizedBox(height: 10),
                // 添加时间选择器
                ElevatedButton(
                  onPressed: () {
                    showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    ).then((value) {
                      if (value != null) {
                        setState(() {
                          selectedTime = value;
                        });
                      }
                    });
                  },
                  child: Text(selectedTime != null
                      ? '已选择时间：${selectedTime!.format(context)}'
                      : '选择时间'),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  // 确定按钮的点击事件
                  if (selectedDate != null && selectedTime != null) {
                    print('选定的日期：$selectedDate');
                    print('选定的时间：$selectedTime');
                    // 在这里执行您的逻辑，例如将选定的日期和时间传递给其他组件
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShoppingCartScreen(),
                      ),
                    ); // 关闭对话框
                  } else {
                    // 提示用户选择日期和时间
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('请先选择日期和时间'),
                      ),
                    );
                  }
                },
                child: Text('确定'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // 关闭对话框
                },
                child: Text('关闭'),
              ),
            ],
          );
        },
      );
    },
  );
}
