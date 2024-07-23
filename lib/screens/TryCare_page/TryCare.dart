import 'package:app/shared/resources/colors.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../top/SearchBar.dart';
import '../TryCare_page/CustomSwiper.dart';
import '../bottom/BottomNavigationWidget.dart';
import 'VideoDetails.dart';


class VideoInfo {
  final String videoUrl;
  final String title;
  final String avatarUrl;
  final String authorName;
  final int viewCount;
  final DateTime date;
  final String Description;

  VideoInfo({
    required this.videoUrl,
    required this.title,
    required this.avatarUrl,
    required this.authorName,
    required this.viewCount,
    required this.date,
    required this.Description,
  });
}
class Trypage extends StatefulWidget {
  const Trypage({Key? key}) : super(key: key);

  @override
  _TrypageState createState() => _TrypageState();
}

class _TrypageState extends State<Trypage> {
  int _selectedIndex = 0; // 当前选定的按钮索引，默认为第一个按钮
  void _onButtonPressed(int index) {
    setState(() {
      _selectedIndex = index;
    });

  }
  List banner = [
    //轮播器图片
    {
      "banner_url": "images/lachao_images/2.jpg",
    },
    {
      "banner_url": "images/lachao_images/3.jpg",
    },
    {
      "banner_url": "images/lachao_images/4.jpg",
    },
    {
      "banner_url": "images/lachao_images/1.jpg", //第一张图片
    },
  ];

  List<VideoInfo> videoInfoList = [
    VideoInfo(
      videoUrl: "images/Videos/cat1.mp4",
      title: "两脚猫",
      avatarUrl: "images/chat_images/img8.png",
      authorName: "旺旺",
      viewCount: 320,
      date: DateTime(2024, 11),
      Description: '小花虽然独立，但也十分亲人。每当主人回家，她总是欢快地迎接，用柔软的身体蹭着主人的腿，似乎在表达自己的深深的依恋之情。她喜欢和主人一起玩耍，有时候甚至会带着她最喜爱的玩具，搔首弄姿，引得主人频频笑声。小花是家里的一员，她带来了无尽的欢乐和温暖。她的存在让生活充满了乐趣，每一天都变得更加美好和有意义。',
    ),
    VideoInfo(
      videoUrl: "images/Videos/cat2.mp4",
      title: "猫猫的成长",
      avatarUrl: "images/chat_images/img7.png",
      authorName: "猫猫拳",
      viewCount: 19,
      date: DateTime(2024, 11),
      Description: '',
    ),
    VideoInfo(
      videoUrl: "images/Videos/dog1.mp4",
      title: "博美",
      avatarUrl: "images/chat_images/img5.png",
      authorName: "猪猪侠",
      viewCount: 400,
      date: DateTime(2024, 11),
      Description: '',
    ),
    VideoInfo(
      videoUrl: "images/Videos/dog2.mp4",
      title: "小个小狗狗",
      avatarUrl: "images/chat_images/img4.png",
      authorName: "啦啦猪",
      viewCount: 319,
      date: DateTime(2024, 11),
      Description: '',
    ),
    VideoInfo(
      videoUrl: "images/Videos/fish1.mp4",
      title: "梦幻斗鱼",
      avatarUrl: "images/chat_images/img2.png",
      authorName: "叻叻猪",
      viewCount: 319,
      date: DateTime(2024, 11),
      Description: '',
    ),
    VideoInfo(
      videoUrl: "images/Videos/fish2.mp4",
      title: "绿色金鱼",
      avatarUrl: "images/chat_images/img6.png",
      authorName: "肥猫",
      viewCount: 319,
      date: DateTime(2024, 11),
      Description: '',
    ),
    // 添加更多视频信息...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  PreferredSize(
        preferredSize: Size.fromHeight(60.0), // 设置更大的高度
        child: AppBar(
        backgroundColor: AppColors.third,
        // 设置标题行背景颜色
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
          titleSpacing: 0, // 移除标题的间距
          title: Row(
            children: [
              const Text(
                '试养',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              const SizedBox(width: 8), // 添加一些间距
              Expanded(
                child: CustomSearchBar(),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
      backgroundColor: const Color.fromRGBO(245, 225, 220, 1.0), // 设置整个页面背景颜色
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 200,
            width: 100,
            child: Padding(
                padding: EdgeInsets.all(0),
                child: CustomSwiper(
                  banner: banner,
                )),
          ),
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
                          "犬类",
                          "猫类",
                          "鸟类",
                          "鱼类",
                          "爬宠类",
                          "虫类",
                          "更多",
                        ];
                        String buttonText =
                        index < buttonTexts.length
                            ? buttonTexts[index]
                            : " ";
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
                        Expanded(
                          child: ListView.builder(
                            itemCount: 6,
                            itemBuilder: (BuildContext context, int index) {
                              double cardWidth = MediaQuery.of(context).size.width * 0.75;
                              double cardHeight = 150.0;
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => VideoDetailsPage(
                                        videoUrl:videoInfoList[index].videoUrl,
                                        name:videoInfoList[index].title,
                                        Description: videoInfoList[index].Description,)),
                                  );
                                },
                              child: CustomWidget(
                                videoUrl: videoInfoList[index].videoUrl,
                                title: videoInfoList[index].title,
                                avatarUrl: videoInfoList[index].avatarUrl,
                                authorName: videoInfoList[index].authorName,
                                viewCount: videoInfoList[index].viewCount,
                                date: videoInfoList[index].date,
                                ),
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
      bottomNavigationBar: BottomNavigationWidget(),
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
}

class CustomWidget extends StatefulWidget {
  final String videoUrl; // List of video URLs
  final String title; // the title or description of the video
  final String avatarUrl; // the url of the author's avatar
  final String authorName; // the name or username of the author
  final int viewCount; // the view count of the video
  final DateTime date; // the date and time of the video

  const CustomWidget({
    Key? key,
    required this.videoUrl,
    required this.title,
    required this.avatarUrl,
    required this.authorName,
    required this.viewCount,
    required this.date,
  }) : super(key: key);

  @override
  _CustomWidgetState createState() => _CustomWidgetState();
}

class _CustomWidgetState extends State<CustomWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoUrl) // Initialize with the first video URL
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
              height:280,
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
        // Information section
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // author avatar
              CircleAvatar(
                backgroundColor: Colors.grey[200],
                radius: 30.0,
                child: Image.asset(
                  widget.avatarUrl,
                  fit: BoxFit.cover,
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
                            '${widget.viewCount} views',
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
