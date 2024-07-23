import 'package:flutter/material.dart';

import '../shared/resources/colors.dart';

class SwipableCard extends StatelessWidget {
  final List<CardInfo> cardInfoList = [
    CardInfo(
      imagePath: 'images/Doctor_images/doctor1.jpg',
      name: '宋杭洲/SONGHANGZHOU',
      position: '安安宠医·宁波康丽宠物中心医院技术院长',
      intro: '擅长：骨科、神经内外科、眼科、肿瘤科以及肾脏内科。执业兽医师，从业14年，师从徐国兴老师，荣获了优秀兽医奖、东西部优秀青年兽医奖等。宋杭洲院长曾先后担任国内大型宠物医院主治医师和技术院长职务；参加欧洲兽医高级学院ESAVS、中国宠物医院兽医师技术联盟、美国康奈尔大学宠物医生再教育等培训。成功完成开胸及胸腰椎间盘突出等高难度手术，在宋院长的人生字典里没有欺骗二字，做到问心无愧，任何病例首先把病患和主人放在心中的第一位。',
    ),
    CardInfo(
      imagePath: 'images/Doctor_images/doctor2.jpg',
      name: '李叶/LIYE',
      position: '安安宠医·上海鹏峰宠物医院猫诊所院长',
      intro: '擅长：猫科、内科、皮肤科。执业兽医师，从业11年。曾培训学习欧洲兽医高级学院ESAVS16期课程以及培训学习中国兽医高级学院CSAVS3期课程。李叶院长的宠医道路是与一只猫咪的因缘际会，让李叶爱猫也更懂猫，深知身患残疾的猫咪内心更加渴望拥有家和温暖，李叶院长更是付之加倍的爱心。此外，李院长也一直在做流浪猫咪和残疾猫咪的收养宣传。凭借对宠物的耐心和爱心，对工作的负责和勤奋，成就今天鹏峰宠物医院资深的宠物医生之一。李叶院长喜欢与顾客交流，在很多顾客眼里，不仅仅是一名好医生，更加是他们和宠物的共同的朋友、家人。',

    ),
    // Add more CardInfo objects for each card
    CardInfo(
      imagePath: 'images/Doctor_images/doctor3.jpg',
      name: '郑志农/ZHENGZHINONG',
      position: '安安宠医·苏州分公司总经理',
      intro: '擅长：熟练各种软组织手术、骨外科、脊椎神经外科等。执业兽医师，从业近20年。热爱宠物医疗行业的郑志农，一直不断努力探索，从未停下学习的脚步，曾参加国内外著名专家的培训近百场。除了在专业上不断耕耘，他还身兼苏州市动物诊疗协会会长，把针对专业医生的培训活动做到了“月月见”，努力推进行业的整体水平。周围人都说他在专业上是个很“拼”的人，而他却说做自己喜欢的事就是大的快乐。',

    ),
    CardInfo(
      imagePath: 'images/Doctor_images/doctor4.jpg',
      name: '屈小平/QUXIAOPING',
      position: '安安宠医·成都区域技术总监',
      intro: '擅长：小动物疑难病、皮肤病、猫病 执业兽医师，从业25年，中国农业大学临床兽医硕士，荣获北京市杰出青年兽医奖。现兼任中国兽医协会宠物诊疗分会理事、小动物皮肤病协会会员，临床兽医继续教育讲师等；曾多次担任小动物大会讲师，并在日本、韩国、澳大利亚及台湾等地区参访交流；在兽医相关刊物上发表多篇文章，并受邀到全国多个城市进行兽医专题讲座70多场。',
    ),
    CardInfo(
      imagePath: 'images/Doctor_images/doctor5.jpg',
      name: '文海桃/WENHAITAO',
      position: '安安宠医·两湖技术总监',
      intro: '擅长：内科和老年病。执业兽医师，从业25年，毕业于华南农业大学，现任中国兽医协会宠物诊疗分会理事、湖南省宠物诊疗行业协会副会长、娄底职业技术学院动物医学客座教授、湖南省武警消防特勤总队警犬基地专职医生。精通于内科、外科疾病和小宠及珍稀动物诊疗，曾多次治疗好各类疑难杂症，临床经验丰富。并秉着对宠物爱心，责任心为原则，深受广大宠物和宠主的爱戴。',
    ),
    CardInfo(
      imagePath: 'images/Doctor_images/doctor6.jpg',
      name: '李开江/LIKAIJIANG',
      position: '安安宠医·广州分公司副总经理',
      intro: '擅长：骨科、外科手术。执业兽医师，从业13年，华南农业大学临床兽医硕士，现任广东科贸学院客座讲师，华南农业大学兽医学院校外指导老师，荣获"中国百家宠物医师"、"华南优秀青年兽医师"、"广州市动物诊疗行业协会优秀兽医师"等奖项。从初只是作为学业需要，在投入到学习和工作中，逐渐对宠物和宠物医生产生浓厚兴趣，成为他坚持和专注的终生事业。',
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15.0),
      height: 250,
      width: 400,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(245, 231, 227, 1.0),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    // 按钮功能待定
                  },
                  child: const Row(
                    children: [
                      Text(
                        '认证医生',
                        style: TextStyle(
                          color: Color.fromRGBO(129, 92, 75, 1.0),
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Color.fromRGBO(129, 92, 75, 1.0),
                        size: 18.0,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: cardInfoList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(7.5, 10.0, 7.5, 10.0),
                  child: GestureDetector(
                    onTap: () {
                      _showDoctorDetails(context, cardInfoList[index]);
                    },
                    child: Container(
                      width: 130,
                      decoration: BoxDecoration(
                        color: Colors.white, // Change card background color here
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15),
                          bottom: Radius.circular(20),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Stack(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                          cardInfoList[index].imagePath),
                                      fit: BoxFit.contain,
                                    ),
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(15),
                                      bottom: Radius.circular(15),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            color: AppColors.forth,
                            // Change card background color here
                            child: Expanded(
                              flex: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cardInfoList[index].name,
                                      style: TextStyle(
                                        color: Colors.white, // Change text color here
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    Text(
                                      cardInfoList[index].position,
                                      style: TextStyle(
                                        color: Colors.white, // Change text color here
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


  void _showDoctorDetails(BuildContext context, CardInfo doctor) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                doctor.imagePath,
                width: 100,
                height: 150,
                fit: BoxFit.fill,
              ),
              Container(
                height: 1,
                color: Colors.grey[400],
                margin: EdgeInsets.symmetric(vertical: 8),
              ),
              Text(doctor.name,
                style: TextStyle( fontWeight: FontWeight.bold,fontSize: 16,)
              ),
              Text('职位：'+ doctor.position),
              Text(doctor.intro),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('关闭'),
            ),
          ],
        );
      },
    );
  }
}

class CardInfo {
  final String imagePath;
  final String name;
  final String position;
  final String intro;

  CardInfo({
    required this.imagePath,
    required this.name,
    required this.position,
    required this.intro,
  });
}
