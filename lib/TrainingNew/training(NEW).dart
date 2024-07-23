import 'package:app/shared/resources/colors.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../screens/bottom/BottomNavigationWidget.dart';
class VideoInfo {
  final String videoUrl;
  final String title;
  final String avatarUrl;
  final String authorName;
  final int viewCount;
  final DateTime date;

  VideoInfo({
    required this.videoUrl,
    required this.title,
    required this.avatarUrl,
    required this.authorName,
    required this.viewCount,
    required this.date,
  });
}

class TrainPage extends StatefulWidget {
  const TrainPage({Key? key}) : super(key: key);

  @override
  _TrainPageState createState() => _TrainPageState();
}

class _TrainPageState extends State<TrainPage> {
  int _selectedIndex = 0; // 当前选定的按钮索引，默认为第一个按钮
  void _onButtonPressed(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<VideoInfo> videoInfoList = [
    VideoInfo(
      videoUrl: "images/Videos/videos1.mp4",
      title: "如何给狗狗剪指甲",
      avatarUrl: "images/chat_images/img1.png",
      authorName: "旺旺",
      viewCount: 320,
      date: DateTime(2024, 11),
    ),
    VideoInfo(
      videoUrl: "images/Videos/videos2.mp4",
      title: "养狗的准备",
      avatarUrl: "images/chat_images/img2.png",
      authorName: "猫猫拳",
      viewCount: 19,
      date: DateTime(2024, 11),
    ),
    VideoInfo(
      videoUrl: "images/Videos/videos3.mp4",
      title: "如何带狗狗乘车",
      avatarUrl: "images/chat_images/img3.png",
      authorName: "猪猪侠",
      viewCount: 400,
      date: DateTime(2024, 11),
    ),
    VideoInfo(
      videoUrl: "images/Videos/videos4.mp4",
      title: "狗狗的生活习惯",
      avatarUrl: "images/chat_images/img4.png",
      authorName: "啦啦猪",
      viewCount: 319,
      date: DateTime(2024, 11),
    ),
    VideoInfo(
      videoUrl: "images/Videos/videos5.mp4",
      title: "狗狗的生活习惯",
      avatarUrl: "images/chat_images/img5.png",
      authorName: "叻叻猪",
      viewCount: 319,
      date: DateTime(2024, 11),
    ),
    VideoInfo(
      videoUrl: "images/Videos/videos6.mp4",
      title: "狗狗的生活习惯",
      avatarUrl: "images/chat_images/img6.png",
      authorName: "肥猫",
      viewCount: 319,
      date: DateTime(2024, 11),
    ),
    // 添加更多视频信息...
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.third,
        // 设置标题行背景颜色
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
         },
        ),
        title: const Center(
          child: Text(
            ' 训练课程',
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
        ),
      ),
      backgroundColor: const Color.fromRGBO(245, 225, 220, 1.0), // 设置整个页面背景颜色
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  flex: 3, // 设置按钮列表的宽度比例
                  child: Container(
                    color: Colors.white54, // 设置背景颜色为白色
                    child: ListView.builder(
                      itemCount: 10, // 假设有10个按钮
                      itemBuilder: (BuildContext context, int index) {
                        // 假设您有一个包含所有按钮文本的列表
                        List<String> buttonTexts = [
                          "全部课程",
                          "社交化",
                          "基本命令",
                          "收回指令",
                          "拉绳训练",
                          "排便训练",
                          "用餐礼仪",
                          "护食纠正",
                          "声音适应性",
                          "高级技能"
                        ];
                        String buttonText =
                        index < buttonTexts.length
                            ? buttonTexts[index]
                            : "默认按钮";
                        return _buildButton(
                            index, buttonText); // 传递 index 以便比较
                      },
                    ),
                  ),
                ),
                Container(
                  width: 12.0,
                  color: Colors.white54,
                ),
                Flexible(
                  flex: 7, // 设置卡片列表的宽度比例
                  child: Container(
                    color: Colors.white54, // 设置背景颜色为白色
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildDropdownButton('种类'),
                            _buildDropdownButton('技能'),
                            _buildDropdownButton('时长'),
                          ],
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: videoInfoList.length,
                            itemBuilder: (BuildContext context, int index) {
                              double cardWidth = MediaQuery
                                  .of(context)
                                  .size
                                  .width * 0.75; // 假设卡片宽度为屏幕宽度的75%
                              double cardHeight = 150.0; // 卡片的高度

                              return CustomWidget(
                                videoUrl: videoInfoList[index].videoUrl,
                                title: videoInfoList[index].title,
                                avatarUrl: videoInfoList[index].avatarUrl,
                                authorName: videoInfoList[index].authorName,
                                viewCount: videoInfoList[index].viewCount,
                                date: videoInfoList[index].date,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
        bottomNavigationBar: BottomNavigationWidget()
    );
  }

  //分类选择按钮
  Widget _buildButton(int index, String text) {
    double buttonWidth = 50.0; // 设置一个固定的宽度
    bool isSelected = index == _selectedIndex;
    Color? buttonColor = isSelected
        ? Colors.white54 // 选定时背景颜色为白色
        : Colors.grey[100]; // 未选定时背景颜色为灰色
    Color textColor = isSelected
        ? Colors.black // 选定时字体颜色为黑色
        : Colors.black; // 未选定时字体颜色也为黑色（您可以根据需要更改）
    Color leftLineColor = isSelected
        ? Colors.green // 选定时左边缘线颜色为绿色
        : Colors.transparent; // 未选定时隐藏左边缘线
    return GestureDetector(
      onTap: () {
        _onButtonPressed(index);
      },
      child: Container(
        width: buttonWidth, // 设置按钮宽度
        decoration: BoxDecoration(
          color: buttonColor,
          border: Border(
            left: BorderSide(color: leftLineColor, width: 4.0), // 左边缘线
          ),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Text(
          text,
          style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.bold : FontWeight
                  .normal // 选定时加粗，未选定时不加粗
          ),
          textAlign: TextAlign.center, // 显式设置文本水平居中
        ),
      ),
    );
  }

  // 定义下拉列表按钮的方法
  Widget _buildDropdownButton(String text) {
    return DropdownButton<String>(
      value: text, // 当前选中的值
      onChanged: (String? newValue) {
      },
      items: <String>[text].map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: const TextStyle(color: Colors.black), // 文字颜色为黑色
          ),
        );
      }).toList(),
    );
  }
}

//视频组件
class CustomWidget extends StatefulWidget {
  final String videoUrl; // the url of the video
  final String title; // the title or description of the video
  final String avatarUrl; // the url of the author's avatar
  final String authorName; // the name or username of the author
  final int viewCount; // the view count of the video
  final DateTime date; // the date and time of the video

  const CustomWidget({
    super.key,
    required this.videoUrl,
    required this.title,
    required this.avatarUrl,
    required this.authorName,
    required this.viewCount,
    required this.date,
  });

  @override
  _CustomWidgetState createState() => _CustomWidgetState();
}

class _CustomWidgetState extends State<CustomWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoUrl)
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            // the video thumbnail
            SizedBox(
              width: 270,
              height: 150,
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            ),

            // the play button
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
            ),
          ],
        ),
        //信息栏
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //作者头像
              CircleAvatar(

                backgroundColor: Colors.grey[200], // 设置背景颜色为灰色

                radius: 30.0, // 设置头像半径为30

                child: Image.asset(

                  widget.avatarUrl, // 假设你更换了图片资源为 'image.jpg'

                  fit: BoxFit.cover, // 图片填充方式为覆盖整个CircleAvatar

                ),

              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(width:7),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const SizedBox(width: 8),
                          // the author name
                          Text(
                            widget.authorName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 16),
                          // the view count
                          Text(
                            '${widget.viewCount}次观看',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              PopupMenuButton(
                icon: const Icon(Icons.more_vert),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'homepage',
                    child: Text('跳转到作者主页'),
                  ),
                  const PopupMenuItem(
                    value: 'share',
                    child: Text('分享视频'),
                  ),
                  const PopupMenuItem(
                    value: 'favorite',
                    child: Text('收藏视频'),
                  ),
                ],
                onSelected: (value) {
                  // handle the selected option
                  switch (value) {
                    case 'homepage':
                    // navigate to the author's homepage
                      break;
                    case 'share':
                    // share the video
                      break;
                    case 'favorite':
                    // favorite the video
                      break;
                  }
                },
              ),
            ],
          ),
        ),
        // the divider
        const Divider(
          color: Colors.black,
        ),
      ],
    );
  }
}
