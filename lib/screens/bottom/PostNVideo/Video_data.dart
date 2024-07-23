class VideoModel {
  final String videoName;  ///视频名称
  final String videoUrl;  ///视频链接
  final String videoImag;  ///视频截图
  bool isAttention;  ///是否关注
  num attentCount;  ///关注的个数
  bool isLike;  ///是否喜欢
  num pariseCount;  ///点赞的个数
  bool iscollect;   ///是否收藏
  num collectCount;   ///收藏的次数
  num shareCount;  ///分享的次数
  final String authorAva;   ///作者头像
  final String authorName;   ///作者名称
  VideoModel({
    required this.videoName,
    required this.videoUrl,
    required this.videoImag,
    required this.isAttention,
    required this.attentCount,
    required this.isLike,
    required this.pariseCount,
    required this.iscollect,
    required this.collectCount,
    required this.shareCount,
    required this.authorAva,
    required this.authorName
  });
  void likeVideo() {

    isLike = !isLike; // 切换点赞状态
    if(isLike == true){pariseCount++;} // 点赞次数加 1
    else{pariseCount--;}
  }
  void collectVideo() {
    iscollect = !iscollect; // 切换收藏状态
    if(iscollect == true){collectCount++;} // 收藏次数加 1
    else{collectCount--;}
  }
  void shareVideo() {
    shareCount++; // 分享次数加 1
  }
  void attentionVideo(){
    isAttention = !isAttention; //切换关注状态
    if(isAttention == true){attentCount++;}
    else{attentCount--;}
  }
}
List<VideoModel> videoList=[
  VideoModel(
    videoName: "视频1",
    videoUrl: "images/Videos/dog2.mp4",
    videoImag: "images/chat_images/img8.png",
    isAttention: false,
    attentCount: 110,
    isLike: true,
    pariseCount: 120,
    iscollect: true,
    collectCount: 100,
    shareCount: 130,
    authorAva: "images/chat_images/img8.png",
    authorName: "用户名"
  ),
  VideoModel(
      videoName: "视频2",
      videoUrl: "images/Videos/dog1.mp4",
      videoImag: "images/chat_images/img7.png",
      isAttention: true,
      attentCount: 70,
      isLike: true,
      pariseCount: 80,
      iscollect: true,
      collectCount: 100,
      shareCount: 90,
      authorAva: "images/chat_images/img7.png",
      authorName: "用户名"
  ),
  VideoModel(
      videoName: "视频3",
      videoUrl: "images/Videos/cat1.mp4",
      videoImag: "images/chat_images/img4.png",
      isAttention: false,
      attentCount: 40,
      isLike: false,
      pariseCount: 50,
      iscollect: true,
      collectCount: 100,
      shareCount: 60,
      authorAva: "images/chat_images/img4.png",
      authorName: "用户名"
  ),
  VideoModel(
      videoName: "视频4",
      videoUrl: "images/Videos/cat2.mp4",
      videoImag: "images/chat_images/img3.png",
      isAttention: false,
      attentCount: 700,
      isLike: false,
      pariseCount: 1000,
      iscollect: true,
      collectCount: 100,
      shareCount: 500,
      authorAva: "images/chat_images/img3.png",
      authorName: "用户名"
  )
];
List<VideoModel> videoList2=[
  VideoModel(
      videoName: "视频5",
      videoUrl: "images/Videos/dog1.mp4",
      videoImag: "images/chat_images/img5.png",
      isAttention: false,
      attentCount: 110,
      isLike: false,
      pariseCount: 120,
      iscollect: true,
      collectCount: 100,
      shareCount: 130,
      authorAva: "images/chat_images/img4.png",
      authorName: "用户名"),
  VideoModel(
      videoName: "视频6",
      videoUrl: "images/Videos/dog2.mp4",
      videoImag: "images/chat_images/img8.png",
      isAttention: true,
      attentCount: 70,
      isLike: true,
      pariseCount: 80,
      iscollect: true,
      collectCount: 100,
      shareCount: 90,
      authorAva: "images/chat_images/img8.png",
      authorName: "用户名"),
  VideoModel(
      videoName: "视频7",
      videoUrl: "images/Videos/fish1.mp4",
      videoImag: "images/chat_images/img1.png",
      isAttention: false,
      attentCount: 40,
      isLike: true,
      pariseCount: 50,
      iscollect: true,
      collectCount: 100,
      shareCount: 60,
      authorAva: "images/chat_images/img1.png",
      authorName: "用户名"),
  VideoModel(
      videoName: "视频8",
      videoUrl: "images/Videos/fish2.mp4",
      videoImag: "images/chat_images/img2.png",
      isAttention: false,
      attentCount: 700,
      isLike: true,
      pariseCount: 1000,
      iscollect: true,
      collectCount: 100,
      shareCount: 500,
      authorAva: "images/chat_images/img2.png",
      authorName: "用户名")
];

