import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'Video_data.dart';
///播放视频的页面
class FindVideoItemPage extends StatefulWidget {
  String tabValue;
  VideoModel videoModel;
  FindVideoItemPage(this.tabValue, this.videoModel);

  @override
  State<StatefulWidget> createState() {
    return FindVideoItemPageState();
  }
}

class FindVideoItemPageState extends State<FindVideoItemPage> {
  ///创建视频播放控制器
  late VideoPlayerController videoPlayerController;
  ///控制更新视频加载初始化完成状态更新
  late Future videoPlayFuture;

  @override
  void initState() {
    super.initState();
    videoPlayerController = VideoPlayerController.asset(widget.videoModel.videoUrl);

    videoPlayFuture = videoPlayerController.initialize().then((_) {
      ///视频初始完成后
      ///调用播放
      videoPlayerController.play();
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        ///播放视频
        buildVideoWidget(),

        ///控制播放视频按钮
        buildControllWidget(),

        ///底部区域的视频介绍
        buildBottmFlagWidget(),

        ///右侧的用户信息按钮区域
        buildRightUserWidget(),
      ],
    );
  }
  ///播放视频
  buildVideoWidget() {
    return FutureBuilder(
      future: videoPlayFuture,
      builder: (BuildContext contex, value) {
        if (value.connectionState == ConnectionState.done) {
          ///点击事件
          return InkWell(
            onTap: () {
              if (videoPlayerController.value.isInitialized) {
                /// 视频已初始化
                if (videoPlayerController.value.isPlaying) {
                  /// 正播放 --- 暂停
                  videoPlayerController.pause();
                } else {
                  ///暂停 ----播放
                  videoPlayerController.play();
                }

                setState(() {});
              } else {
                ///未初始化
                videoPlayerController.initialize().then((_) {
                  videoPlayerController.play();
                  setState(() {});
                });
              }
            },
            child: VideoPlayer(videoPlayerController),
          );
        } else {
          return Container(
            alignment: Alignment.center,
            ///圆形加载进度
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
  ///控制播放视频按钮
  buildControllWidget(){
    return Positioned.fill(
      child: Center(
        child: IconButton(
          icon: Icon(
            videoPlayerController.value.isPlaying
                ? null
                : Icons.play_arrow,
            color: Colors.white,
            size: 48,
          ),
          onPressed: () {
            setState(() {
              videoPlayerController.value.isPlaying
                  ? videoPlayerController.pause()
                  : videoPlayerController.play();
            });
          },
        ),
      ),
    );
  }
  ///底部区域的视频介绍
  buildBottmFlagWidget() {
    return Positioned(
      bottom: 0, // 确保这个 Positioned 位于 Stack 底部
      left: 0,
      right: 0,
      child: Container(
        color: Colors.black.withOpacity(0.7), // 添加半透明背景，可根据需要调整
        padding: EdgeInsets.symmetric(horizontal: 10), // 添加适当的内边距
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '@' + widget.videoModel.authorName,
              style: TextStyle(
                color: Colors.white, // 设置文本颜色为白色
                fontSize: 20, // 设置文本大小
                fontWeight: FontWeight.bold, // 设置文本为粗体
              ),
            ),
            Text(
              widget.videoModel.videoName, // 显示视频名称
              style: TextStyle(
                color: Colors.white, // 设置文本颜色为白色
                fontSize: 20, // 设置文本大小
                fontWeight: FontWeight.bold, // 设置文本为粗体
              ),
            ),
          ],
        )
      ),
    );
  }
  ///右侧的用户信息按钮区域
  buildRightUserWidget() {
    return Positioned(
      right: 5,
      top: 180,
      bottom: 0, // 使组件从顶部延伸到底部
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // 垂直居中
        children: [
          // 用户头像组件
          Stack(
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 10), // 在头像下方添加一些空间
                child: CircleAvatar(
                  backgroundImage: Image.asset(widget.videoModel.authorAva).image,
                  radius: 30, // 设置头像大小
                ),
              ),
              if (!widget.videoModel.isAttention)
                Positioned(
                    bottom: 0,
                    left: 20,
                    child: InkWell(
                      onTap: () {
                        widget.videoModel.attentionVideo();
                        setState(() {
                          // 当状态更新后，重新构建此部件
                        });
                      },
                      child: Container(
                        width: 25, // 设置容器宽度
                        height: 25, // 设置容器高度
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle, // 设置容器形状为圆形
                          color: Colors.red, // 设置背景颜色为红色
                        ),
                        child: Center(
                          child: const Icon(
                            Icons.add,
                            color: Colors.white, // 设置图标颜色为白色
                          ),
                        ),
                      ),
                    )
                )

            ],
          ),
          SizedBox(
            height: 20,
          ),
          // 点赞组件
         Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(
                  Icons.favorite_border, // 未使用的爱心图标
                  color: widget.videoModel.isLike ? Colors.red : Colors.grey, // 根据 isLike 状态改变颜色
                  size: 40,
                ),
                onPressed: (){
                  widget.videoModel.likeVideo();
                  setState(() {});
                },
              ),
              SizedBox(width: 5), // 在图标和文本之间添加一些空间
              Text(
                widget.videoModel.pariseCount.toString(), // 显示点赞次数
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          //  收藏组件
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: (){
                  widget.videoModel.collectVideo();
                  setState(() {});
                },
                icon: Icon(
                  Icons.star_border, // 分享图标
                  color: widget.videoModel.iscollect ? Colors.yellow : Colors.grey, // 根据 iscollect 状态改变颜色
                  size: 40,
                ),
              ),
              SizedBox(width: 5), // 在图标和文本之间添加一些空间
              Text(
                widget.videoModel.collectCount.toString(), // 显示分享次数
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          // 分享组件
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                  onPressed: (){
                    widget.videoModel.shareVideo();
                    setState(() {});
                  },
                  icon: Icon(
                    Icons.share, // 分享图标
                    color: Colors.grey, // 设置图标颜色
                    size: 40,
                  ),
              ),
              SizedBox(width: 5), // 在图标和文本之间添加一些空间
              Text(
                widget.videoModel.shareCount.toString(), // 显示分享次数
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
  @override
  void dispose() {
    super.dispose();
    videoPlayerController.dispose();
  }

}