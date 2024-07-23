class Merchant {
  final List<String> homeImage;  // 首页轮播图片
  final List<String> recommendImage;  // 推荐图片
  final List<String> recommendText;  // 推荐文本
  final List<String> concernImage;  // 关注图片
  final List<String> concernText;  // 关注文本
  final List<String> DetailsPhoto;
  Merchant({
    required this.homeImage,
    required this.recommendImage,
    required this.recommendText,
    required this.concernImage,
    required this.concernText,
    required this.DetailsPhoto,
  });
}
List<Merchant> merchant = [
  Merchant(
    homeImage: [
    'images/2X/Home01.png',
    'images/2X/Home02.jpg',
    'images/2X/Home03.jpg',
    'images/2X/Home03.jpg'
  ],
    recommendImage: [
      'images/homePage/followed0.png',
      'images/homePage/followed1.png',
      'images/homePage/followed2.png',
      'images/homePage/followed3.png'
    ],
    recommendText: [
      '英国短猫好可爱鸭！！',
      '狗狗突然乱尿，尿少，膀光结石手术治疗全过程！',
      '狗狗在外好奇玩耍，头部却被咬伤出血！',
      '狗狗严重跛行，无法正常行走，只因这个骨骼疾病！'],

    concernImage: [
      'images/homePage/recomended0.jpg',
      'images/homePage/recomended1.jpg',
      'images/homePage/recomended2.jpg',
      'images/homePage/recomended3.jpg'
    ],
    concernText: [
      '布偶猫送去寄养，这间寄养好不错呀！！！！',
      '索来多项圈 狗狗福星 家长的驱虫好帮手',
      '最方便易操作的洁牙好物————派维清洁牙粉',
      '《好物推荐》索莱多驱虫项圈'],

    DetailsPhoto: [
      'images/homePage/details0.jpg',
      'images/homePage/details1.jpg',
      'images/homePage/details2.jpg',
      'images/homePage/details3.jpg',
      'images/homePage/details4.jpg',
      'images/homePage/details5.jpg',
      'images/homePage/details6.jpg',
      'images/homePage/details7.jpg',
    ],
  ),
];