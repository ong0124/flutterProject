class Merchant {
  final String image01;  //商家图片01
  final String name;  //商家名
  final double rating;  //商家评分
  final int sales;  //月销售量
  final double averagePrice;  //人均价格
  final double starting;  //起始配送费
  final double delivery;  //配送费
  final List<String> tags1;  //标签1
  final List<String> tags2;  //标签2
  final String businessHours;  //营业时间
  final String address;  //地址
  final double distance;  //驾车距离
  final int time;  //驾车时间
  final List<List<String>> userImage;  //用户头像及评论图片
  final List<String> userName;  //用户名
  final List<int> userScore; //用户评分
  final List<String> userReview; //用户评论
  final List<String> question; //问题
  final List<List<String>> answer; //回答

  Merchant({
    required this.image01,
    required this.name,
    required this.rating,
    required this.sales,
    required this.averagePrice,
    required this.starting,
    required this.delivery,
    required this.tags1,
    required this.tags2,
    required this.businessHours,
    required this.address,
    required this.distance,
    required this.time,
    required this.userImage,
    required this.userName,
    required this.userScore,
    required this.userReview,
    required this.question,
    required this.answer,
  });
}
List<Merchant> merchants = [
  Merchant(
    image01:'images/3X/PetHotel01.jpg',
    name: '旺财宠物店',
    rating: 4.5,
    sales: 1000,
    averagePrice: 88,
    starting: 18,
    delivery: 2,
    tags1: ['美容护理', '全国连锁'],
    tags2: ['10减3', '35减10', '68减20'],
    businessHours:'周一,周二,周四至周日 09:00-21:00 周三休息',
    address:'集美区 侨英街道668号',
    distance: 9.2,
    time: 14,
    userImage: [['images/3X/Headshot02.jpg','images/3X/Review01.jpg','images/3X/Review02.jpg','images/3X/Review03.jpg',],
      ['images/3X/Headshot03.jpg','images/3X/Review04.jpg','images/3X/Review05.jpg','images/3X/Review06.jpg',],],
    userName: ['宠博士001',"布鲁斯"],
    userScore: [4,5],
    userReview: ['我非常满意这家宠物寄养店的环境和设施，每次寄养回来，我的猫咪都显得特别开心和健康。他们的服务周到，价格也合理，强烈推荐给需要寄养宠物的朋友们。',
      '这家宠物寄养店的服务真是太棒了！我的狗狗在这里度过了愉快的时光，工作人员都非常专业和细心，让我放心地将它交给他们照顾。',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  Merchant(
    image01:'images/3X/PetHotel02.jpg',
    name: '快乐宝贝宠物店',
    rating: 5.0,
    sales: 9999,
    averagePrice: 648,
    starting: 50,
    delivery: 2.5,
    tags1: ['宠物生活', '宠物用品'],
    tags2: ['满6减2', '30减9', '100减29'],
    businessHours: '周一，周二，周四至周日 09:00-21:00',
    address:'集美区 侨英街道666号',
    distance: 9.2,
    time: 14,
    userImage: [['images/3X/Headshot02.jpg','images/3X/Review01.jpg','images/3X/Review02.jpg','images/3X/Review03.jpg',],
      ['images/3X/Headshot03.jpg','images/3X/Review04.jpg','images/3X/Review05.jpg','images/3X/Review06.jpg',],],
    userName: ['宠博士002',"布鲁斯"],
    userScore: [4,5],
    userReview: ['我非常满意这家宠物寄养店的环境和设施，每次寄养回来，我的猫咪都显得特别开心和健康。他们的服务周到，价格也合理，强烈推荐给需要寄养宠物的朋友们。',
      '这家宠物寄养店的服务真是太棒了！我的狗狗在这里度过了愉快的时光，工作人员都非常专业和细心，让我放心地将它交给他们照顾。',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  Merchant(
    image01:'images/3X/PetHotel03.jpg',
    name: '得宠屋',
    rating: 4.8,
    sales: 2000,
    averagePrice: 73,
    starting: 18,
    delivery: 2,
    tags1: ['医疗美容', '寄养售卖'],
    tags2: ['25减4', '50减10', '99减20'],
    businessHours: '周一，周二，周四至周日 09:00-21:00',
    address:'集美区 侨英街道451号',
    distance: 9.2,
    time: 14,
    userImage: [['images/3X/Headshot02.jpg','images/3X/Review01.jpg','images/3X/Review02.jpg','images/3X/Review03.jpg',],
      ['images/3X/Headshot03.jpg','images/3X/Review04.jpg','images/3X/Review05.jpg','images/3X/Review06.jpg',],],
    userName: ['宠博士003',"布鲁斯"],
    userScore: [4,5],
    userReview: ['我非常满意这家宠物寄养店的环境和设施，每次寄养回来，我的猫咪都显得特别开心和健康。他们的服务周到，价格也合理，强烈推荐给需要寄养宠物的朋友们。',
      '这家宠物寄养店的服务真是太棒了！我的狗狗在这里度过了愉快的时光，工作人员都非常专业和细心，让我放心地将它交给他们照顾。',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  Merchant(
    image01:'images/3X/PetHotel04.jpg',
    name: '小佩宠物',
    rating: 4.4,
    sales: 700,
    averagePrice: 50,
    starting: 18,
    delivery: 2,
    tags1: ['专业至上', '服务为先'],
    tags2: ['10减3', '35减10', '68减20'],
    businessHours: '周一，周二，周四至周日 09:00-21:00',
    address:'集美区 集美大道668号',
    distance: 9.2,
    time: 14,
    userImage: [['images/3X/Headshot02.jpg','images/3X/Review01.jpg','images/3X/Review02.jpg','images/3X/Review03.jpg',],
      ['images/3X/Headshot03.jpg','images/3X/Review04.jpg','images/3X/Review05.jpg','images/3X/Review06.jpg',],],
    userName: ['宠博士004',"布鲁斯"],
    userScore: [4,5],
    userReview: ['我非常满意这家宠物寄养店的环境和设施，每次寄养回来，我的猫咪都显得特别开心和健康。他们的服务周到，价格也合理，强烈推荐给需要寄养宠物的朋友们。',
      '这家宠物寄养店的服务真是太棒了！我的狗狗在这里度过了愉快的时光，工作人员都非常专业和细心，让我放心地将它交给他们照顾。',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  //更多商家数据...
];