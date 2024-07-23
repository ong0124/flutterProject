import 'package:app/screens/home_page/homepage.dart';
import 'package:flutter/material.dart';
import 'Video_data.dart';
import 'FindVideo.dart';

class VideoPage extends StatefulWidget {
  //const MyHomePage({super.key, required this.title});
  //final String title;
  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> with SingleTickerProviderStateMixin {

  List<String> tabTextList = ["关注", "推荐", "本地"];
  List<Tab> tabWidgetList = [];

  late TabController tabController;

  @override
  void initState() {
    super.initState();
    for (var value in tabTextList) {
      tabWidgetList.add(Tab(
        text: "$value",
      ));
    }
    tabController = new TabController(length: tabTextList.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return buildRootBody();
  }

  Widget buildRootBody() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
        ),
        title: buildTabBarWidget(),
      ),
      body: Container(
        color: Colors.black,
        child: buildTableViewWidget(),
      ),
    );
  }

  ///构建 TabBarView
  buildTableViewWidget() {
    return TabBarView(
      controller: tabController,
      children: tabTextList
          .map((value) => buildTableViewItemWidget(value))
          .toList(),
    );
  }

  Widget buildTableViewItemWidget(String value) {
    List<VideoModel> list = [];
    if (value == "推荐") {
      list = videoList;
    } else {
      list = videoList2;
    }
    return PageView.builder(

      /// pageview中 子条目的个数
        itemCount: list.length,

        /// 上下滑动
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index) {
          VideoModel videoModel = list[index];
          return buildPageViewItemWidget(value, videoModel);
        });
  }

  buildPageViewItemWidget(String value, VideoModel videoModel) {
    return FindVideoItemPage(value, videoModel);
  }

  buildTabBarWidget() {
    return TabBar(
      controller: tabController,
      tabs: tabWidgetList,
      indicator: BoxDecoration(),
      // 不显示指示器
      tabAlignment: TabAlignment.center,
      // 将标签居中
      isScrollable: true,

      ///是否可滚动
      labelStyle: TextStyle(fontSize: 25),
      indicatorSize: TabBarIndicatorSize.label,

      ///指示器的宽度与文字对齐
      onTap: (index) {
        // 在这里处理标签选项卡点击事件
        // 根据标签索引执行相应的操作，比如更新页面内容
      },
    );
  }
}
