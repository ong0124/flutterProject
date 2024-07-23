import 'package:app/screens/mall/productDetailsPage.dart';
import 'package:app/shared/resources/colors.dart';
import 'package:flutter/material.dart';
import '../../top/SearchBar.dart';
import '../bottom/BottomNavigationWidget.dart';

List<Map<String, String>> _imageList1 = [
  {'image': 'images/Mallimages/fuli1.png','name':'猫咪零食猫条180支整箱','money':'9.9','sale':'20'},
  {'image': 'images/Mallimages/fuli2.png','name':'土狗狗粮10斤装幼犬成犬中华田园犬专用通用型全价小幼狗大型犬粮','money':'60','sale':'90'},
  {'image': 'images/Mallimages/fuli3.png','name':'LumaMix 四季轻薄原创猫咪可爱口水巾宠物衣服伊丽莎白圈驱虫','money':'20','sale':'100'},
  {'image': 'images/Mallimages/fuli4.png','name':'2024新款夏季狗狗薄款休闲背心幼小型比熊泰迪夏天宠物衣服可牵引','money':'19.9','sale':'120'},
  {'image': 'images/Mallimages/fuli5.png','name':'中国斗鱼饲料小颗粒增红鱼粮金鱼曼龙浮专用细鱼食小型鱼普叉鱼料','money':'5.5','sale':'200'},
  {'image': 'images/Mallimages/fuli6.jpg','name':'鹦鹉鸟粮饲料虎皮玄凤牡丹鸟食带壳黄谷子五色黍子春夏混合专用粮','money':'50','sale':'20'},
];

class MallPage extends StatefulWidget {
  const MallPage({Key? key}) : super(key: key);

  @override
  _MallPageState createState() => _MallPageState();
}

class _MallPageState extends State<MallPage> {
  int _selectedIndex = 0; // 当前选定的按钮索引，默认为第一个按钮
  void _onButtonPressed(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> imageUrls = [
      "images/Mallimages/item1.png",
      "images/Mallimages/item2.png",
      "images/Mallimages/item3.png",
      "images/Mallimages/item4.png",
      "images/Mallimages/item5.jpg",
      "images/Mallimages/item6.png",
      "images/Mallimages/item7.png",
      "images/Mallimages/item8.png",
      "images/Mallimages/item9.png",
      "images/Mallimages/item10.png"
    ];

    // 定义不同的标题列表
    List<String> titles = [
      "全包大狗狗雨衣防水防脏",
      "条纹POLO衫小狗狗衣服",
      "宠物剃毛器猫咪电推剪",
      "专业宠物弯鱼骨剪刀",
      "猫罐头主食罐猫咪零食24罐整箱",
      "猫窝四季通用猫房子",
      "巴狗八哥冻干狗粮10斤",
      "中华草龟专用龟粮乌龟饲料",
      "狗窝四季通用夏天宠物窝",
      "狗窝夏天铁艺清凉四季通用宠物猫床"
    ];

    List<String> productDescription = [
      "无论是阳光普照还是雨水滂沱，您的可爱狗狗都能保持干燥和清洁！我们的全包式雨衣不仅能防水，还能防脏，让您的宠物在户外尽情玩耍，而不用担心天气变化。",
      "让您的小狗狗成为街头时尚的焦点！我们的条纹POLO衫不仅舒适，而且时尚。让您的宠物散发出独特的魅力，成为人们眼中的宠物时尚达人。",
      "为您的宠物提供专业的护理！我们的弯鱼骨剪刀设计独特，适合各种宠物毛发护理需求。让您在家中也能轻松为您的宠物打造时尚造型，展现出专业级别的护理技巧。",
      "当您为宠物做美容或修剪时，专业工具至关重要。我们的专业宠物弯鱼骨剪刀是您必备的利器之一。其精细设计和优质材料确保了持久的锋利度和舒适的使用体验。无论是修剪毛发、修饰造型还是修剪爪子，这把剪刀都能轻松胜任。让您在家中也能为您的爱宠提供专业级别的护理，让它们保持美丽整洁。",
      "满足您猫咪的味蕾！我们的主食罐和零食为您的猫咪提供丰富的口味选择，每一口都是对品质的承诺。为您的宠物提供健康、美味的饮食体验。",
      "让您的猫咪拥有一个舒适的港湾！我们的猫窝设计精致，不论是寒冷的冬日还是温暖的夏季，都能为您的猫咪提供一个安全、舒适的休息环境。",
      "为您的狗狗提供天然、健康的营养！我们的八哥冻干狗粮精选优质原料，经过特殊工艺加工而成，保留了所有营养成分。让您的狗狗健康快乐地成长。",
      "关爱您的中华草龟！我们的专用龟粮为您的乌龟提供全面营养支持，保持其健康和活力。让您的宠物龟儿在您的呵护下茁壮成长。",
      "给您的狗狗打造一个舒适的家！我们的狗窝设计舒适、实用，适用于各种季节。无论是夏日的炎炎烈日还是冬季的寒冷天气，都能为您的宠物提供一个安全、温暖的休息空间。",
      "为您的宠物打造一处清凉天堂！我们的铁艺狗窝设计独特，不仅美观耐用，还能为您的宠物提供清凉的休息环境。让您的狗狗或猫咪在炎炎夏日中拥有一个舒适的休息地点。"
    ];
    List<double> productPrice = [
      15.99,
      29.75,
      42.50,
      12.25,
      55.80,
      18.60,
      36.99,
      8.75,
      64.20,
      20.45,
    ];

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
                  '商城',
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
            const SizedBox(height: 10),
            _buildImageSlider(),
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
                            "宠物",
                            "宠物饲料",
                            "宠物用品",
                            "宠物衣物",
                            "宠物医药"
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
                              itemCount: 10,
                              itemBuilder: (BuildContext context, int index) {
                                double cardWidth = MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.75; // 假设卡片宽度为屏幕宽度的75%
                                double cardHeight = 150.0; // 卡片的高度

                                return CustomWidget(
                                  imageUrl: imageUrls[index % imageUrls.length],
                                  title: titles[index % titles.length],
                                  productDescription: productDescription[index %  productDescription.length],
                                  productPrice:productPrice[index % productPrice.length],
                                  date: DateTime(2024, 11), // 视频发布时间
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

  Widget _buildImageSlider() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15.0),
      height: 200,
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
                const Text(
                  '福利',
                  style: TextStyle(
                    color: Color.fromRGBO(129, 92, 75, 1.0),
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // 按钮功能待定
                  },
                  child: const Row(
                    children: [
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
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10.0),
            height: 160,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(234, 209, 201, 1.0),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _imageList1.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(7.5, 10.0, 7.5, 10.0),
                    child: GestureDetector(
                      onTap: () {
                        // 点击卡片触发功能
                      },
                      child: Container(
                        width: 115,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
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
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(15),
                                      ),
                                    ),
                                    child: Image.asset(
                                      _imageList1[index]['image'] ?? 'path_to_placeholder_image.jpg',
                                      width: 250,
                                      height: 120,
                                      fit: BoxFit.fitHeight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _imageList1[index]['name'] ?? '1',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    Text(
                                      '¥${_imageList1[index]['money'] ?? '1'}',
                                      style: TextStyle(
                                        color: Color.fromRGBO(211, 101, 55, 1.0),
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '月销${_imageList1[index]['sale'] ?? '1'}',
                                      style: TextStyle(
                                        color: Color.fromRGBO(143, 142, 142, 1.0),
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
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
          ),
        ],
      ),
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

//视频组件
class CustomWidget extends StatefulWidget {
  final String imageUrl; // the url of the video
  final String title; // the title or description of the video
  final DateTime date;
  final String productDescription;
  final double productPrice;// the date and time of the video

  const CustomWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.date,
    required this.productDescription,
    required this. productPrice,
  });

  @override
  _CustomWidgetState createState() => _CustomWidgetState();
}

class _CustomWidgetState extends State<CustomWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
      // 在此处导航到详细页面，你需要替换成你的详细页面路由
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductDetailsPage(
            title: widget.title,
            Description: widget.productDescription,
            productPrice: widget.productPrice,
            imageUrl: widget.imageUrl,
            Rating: 4.5,
          ), // 替换成你的详细页面
        ),
      );
    },
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            Image.asset(
              widget.imageUrl,
              fit: BoxFit.cover,
              height: 150, // 设置图片高度
            ),
          ],
        ),
        //信息栏
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              PopupMenuButton(
                icon: const Icon(Icons.more_vert,size: 20),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'homepage',
                    child: Text('跳转到作者主页'),
                  ),
                  const PopupMenuItem(
                    value: 'share',
                    child: Text('分享'),
                  ),
                  const PopupMenuItem(
                    value: 'favorite',
                    child: Text('收藏'),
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
    ),
    );
  }
}