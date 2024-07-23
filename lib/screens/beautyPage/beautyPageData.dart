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
    image01:'images/5X/PetGroom01.png',
    name: '梦想宠物美容',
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
    userImage: [['images/5X/Headshot02.jpg','images/5X/Note01.jpg','images/5X/Review02.jpg','images/5X/Review03.jpg',],
      ['images/5X/Headshot03.jpg','images/5X/Review04.jpg','images/5X/Review05.jpg','images/5X/Review06.jpg',],],
    userName: ['宠博士001',"布鲁斯"],
    userScore: [4,5],
    userReview: ['这家宠物美容店环境优雅，设施齐全，清洁整洁。专业美容师态度亲切，技术娴熟，对宠物细心呵护，让我的宠物在美容过程中感到舒适和放松。美容效果非常满意，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，强烈推荐！',
      '这家宠物美容店服务态度极好，专业水准高超，设备齐全先进。美容师对宠物细心呵护，耐心细致，让宠物在美容过程中感到舒适和放松。美容效果非常出色，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，价格合理，值得信赖和推荐！',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  Merchant(
    image01:'images/5X/PetGroom02.jpg',
    name: '派多格宠物护理',
    rating: 5.0,
    sales: 9999,
    averagePrice: 648,
    starting: 50,
    delivery: 2.5,
    tags1: ['限时特惠', '推荐有礼'],
    tags2: ['满6减2', '30减9', '100减29'],
    businessHours: '周一，周二，周四至周日 09:00-21:00',
    address:'集美区 侨英街道666号',
    distance: 9.2,
    time: 14,
    userImage: [['images/5X/Headshot02.jpg','images/5X/Note01.jpg','images/5X/Review02.jpg','images/5X/Review03.jpg',],
      ['images/5X/Headshot03.jpg','images/5X/Review04.jpg','images/5X/Review05.jpg','images/5X/Review06.jpg',],],
    userName: ['宠博士002',"布鲁斯"],
    userScore: [4,5],
    userReview: ['这家宠物美容店环境优雅，设施齐全，清洁整洁。专业美容师态度亲切，技术娴熟，对宠物细心呵护，让我的宠物在美容过程中感到舒适和放松。美容效果非常满意，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，强烈推荐！',
      '这家宠物美容店服务态度极好，专业水准高超，设备齐全先进。美容师对宠物细心呵护，耐心细致，让宠物在美容过程中感到舒适和放松。美容效果非常出色，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，价格合理，值得信赖和推荐！',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  Merchant(
    image01:'images/5X/PetGroom03.jpg',
    name: '宠暇咪',
    rating: 4.8,
    sales: 2000,
    averagePrice: 73,
    starting: 18,
    delivery: 2,
    tags1: ['会员专享', '积分兑换商品'],
    tags2: ['25减4', '50减10', '99减20'],
    businessHours: '周一，周二，周四至周日 09:00-21:00',
    address:'集美区 侨英街道451号',
    distance: 9.2,
    time: 14,
    userImage: [['images/5X/Headshot02.jpg','images/5X/Note01.jpg','images/5X/Review02.jpg','images/5X/Review03.jpg',],
      ['images/5X/Headshot03.jpg','images/5X/Review04.jpg','images/5X/Review05.jpg','images/5X/Review06.jpg',],],
    userName: ['宠博士003',"布鲁斯"],
    userScore: [4,5],
    userReview: ['这家宠物美容店环境优雅，设施齐全，清洁整洁。专业美容师态度亲切，技术娴熟，对宠物细心呵护，让我的宠物在美容过程中感到舒适和放松。美容效果非常满意，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，强烈推荐！',
      '这家宠物美容店服务态度极好，专业水准高超，设备齐全先进。美容师对宠物细心呵护，耐心细致，让宠物在美容过程中感到舒适和放松。美容效果非常出色，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，价格合理，值得信赖和推荐！',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  Merchant(
    image01:'images/5X/PetGroom04.jpg',
    name: '狗勾宠物造型',
    rating: 4.4,
    sales: 700,
    averagePrice: 50,
    starting: 18,
    delivery: 2,
    tags1: ['专业团队', '服务为先'],
    tags2: ['10减3', '35减10', '68减20'],
    businessHours: '周一，周二，周四至周日 09:00-21:00',
    address:'集美区 集美大道668号',
    distance: 9.2,
    time: 14,
    userImage: [['images/5X/Headshot02.jpg','images/5X/Note01.jpg','images/5X/Review02.jpg','images/5X/Review03.jpg',],
      ['images/5X/Headshot03.jpg','images/5X/Review04.jpg','images/5X/Review05.jpg','images/5X/Review06.jpg',],],
    userName: ['宠博士004',"布鲁斯"],
    userScore: [4,5],
    userReview: ['这家宠物美容店环境优雅，设施齐全，清洁整洁。专业美容师态度亲切，技术娴熟，对宠物细心呵护，让我的宠物在美容过程中感到舒适和放松。美容效果非常满意，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，强烈推荐！',
      '这家宠物美容店服务态度极好，专业水准高超，设备齐全先进。美容师对宠物细心呵护，耐心细致，让宠物在美容过程中感到舒适和放松。美容效果非常出色，宠物焕发光彩，毛发柔顺亮丽。整体感觉非常满意，价格合理，值得信赖和推荐！',],
    question: ['狗狗打狂犬多少','猫咪打狂犬疫苗多少钱'],
    answer:[['不知道','你猜','玩原神玩的'],['一伯万!']],
  ),
  //更多商家数据...
];