import 'package:flutter/material.dart';
import './beautyPageData.dart';

class SpecificMerchantPage extends StatefulWidget {
  final Merchant merchant;
  const SpecificMerchantPage(this.merchant, {super.key});

  @override
  _SpecificMerchantPageState createState() => _SpecificMerchantPageState();
}

class _SpecificMerchantPageState extends State<SpecificMerchantPage> {
  // 当前选中的标签索引，默认为第一个标签
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromRGBO(234, 209, 201, 1.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 第一部分
              Container(
                margin: const EdgeInsets.only(top: 20.0),
                child: Card(
                  color: const Color.fromRGBO(245, 231, 227, 1.0), // 卡片的背景颜色
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8.0),
                      bottomRight: Radius.circular(8.0),
                    ),
                  ),
                  elevation: 2.0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 上半部分
                      Stack(
                        children: [
                          // 商家图片
                          Container(
                            height: 200.0,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(15.0),
                                bottomRight: Radius.circular(15.0),
                              ),
                              image: DecorationImage(
                                image: AssetImage(widget.merchant.image01),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // 返回箭头按钮
                          Positioned(
                            top: 10.0,
                            left: 10.0,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.3),
                                  // 设置底色为透明的黑色
                                  shape: BoxShape.circle, // 将容器形状设置为圆形
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white.withOpacity(
                                      0.5), // 设置箭头为透明的白色
                                ),
                              ),
                            ),
                          ),
                          // 收藏按钮
                          Positioned(
                            top: 3.0,
                            right: 35.0,
                            child: IconButton(
                              iconSize: 35.0, // 设置图标的大小
                              icon: Icon(
                                Icons.star,
                                color: Colors.black.withOpacity(
                                    0.4), // 设置图标颜色透明度
                              ),
                              onPressed: () {
                                // 执行收藏功能
                              },
                            ),
                          ),
                          // 分享按钮
                          Positioned(
                            top: 3.0,
                            right: 3.0,
                            child: IconButton(
                              iconSize: 29.0, // 设置图标的大小
                              icon: Icon(
                                Icons.share,
                                color: Colors.black.withOpacity(
                                    0.4), // 设置图标颜色透明度
                              ),
                              onPressed: () {
                                // 执行分享功能
                              },
                            ),
                          ),
                        ],
                      ),
                      // 下半部分
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                            14.0, 16.0, 16.0, 0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // 主标题
                            Text(
                              widget.merchant.name,
                              style: const TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // 评分和星星
                            Row(
                              children: [
                                for (int i = 0; i <
                                    widget.merchant.rating.toInt(); i++)
                                  const Icon(
                                    Icons.star,
                                    color: Color.fromRGBO(234, 202, 101, 1.0),
                                    size: 20,
                                  ),
                                for (int i = widget.merchant.rating.toInt(); i <
                                    5; i++)
                                  const Icon(
                                    Icons.star_outline,
                                    color: Color.fromRGBO(234, 202, 101, 1.0),
                                    size: 20,
                                  ),
                                const SizedBox(width: 8.0),
                                Text(
                                  '${widget.merchant.rating}分',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8.0),
                            // 商家状态和营业时间
                            Row(
                              children: [
                                const Text(
                                  '休息中',
                                  style: TextStyle(
                                    color: Color.fromRGBO(192, 70, 135, 1.0),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 8.0),
                                Expanded(
                                  child: Text(
                                    widget.merchant.businessHours,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8.0),
                                // 向右箭头按钮
                                IconButton(
                                  icon: const Icon(
                                    Icons.arrow_forward_ios,
                                    color: Colors.black,
                                  ),
                                  onPressed: () {
                                    // 点击箭头按钮的功能
                                  },
                                ),
                              ],
                            ),
                            // 标签
                            Row(
                              children: widget.merchant.tags2.map((tag) =>
                              [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                    vertical: 3.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromRGBO(
                                        150, 104, 87, 1.0),
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  child: Text(
                                    tag,
                                    style: const TextStyle(
                                      color: Color.fromRGBO(245, 231, 227, 1.0),
                                      fontSize: 16.0, // 文本大小
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8.0),
                              ]).expand((list) => list).toList(),
                            ),
                            const SizedBox(height: 40.0),
                            // 地址
                            Text(
                              widget.merchant.address,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 16.0, // 文本大小
                                fontWeight: FontWeight.bold, // 文本加粗
                              ),
                            ),
                            // 到达距离和时间
                            Row(
                              children: [
                                Text(
                                  '驾车${widget.merchant
                                      .distance}km,需约${widget.merchant
                                      .time}分钟',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 16.0, // 文本大小
                                    fontWeight: FontWeight.bold, // 文本加粗
                                  ),
                                ),
                                const Spacer(),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  // 设置底部间距
                                  child: Align(
                                    alignment: Alignment.bottomRight,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        // 出租车图标
                                        Ink(
                                          decoration: const ShapeDecoration(
                                            color: Color.fromRGBO(
                                                234, 209, 201, 1.0),
                                            shape: CircleBorder(),
                                          ),
                                          child: IconButton(
                                            icon: const Icon(
                                              Icons.local_taxi,
                                              color: Color.fromRGBO(
                                                  150, 104, 87, 1.0),
                                            ),
                                            iconSize: 28.0,
                                            onPressed: () {
                                              // 点击出租车图标的功能
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 14.0),
                                        // 调整按钮之间的间距
                                        // 电话图标
                                        Ink(
                                          decoration: const ShapeDecoration(
                                            color: Color.fromRGBO(
                                                234, 209, 201, 1.0),
                                            shape: CircleBorder(),
                                          ),
                                          child: IconButton(
                                            icon: const Icon(
                                              Icons.phone,
                                              color: Color.fromRGBO(
                                                  150, 104, 87, 1.0),
                                            ),
                                            iconSize: 28.0,
                                            onPressed: () {
                                              // 点击电话图标的功能
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // 第二部分
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16.0),
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(150, 104, 87, 1.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildTagButton('优惠', 0, Icons.local_offer),
                    ),
                    Expanded(
                      child: _buildTagButton('品牌', 1, Icons.shopping_bag),
                    ),
                    Expanded(
                      child: _buildTagButton('评价', 2, Icons.rate_review),
                    ),
                    const SizedBox(width: 100.0),
                  ],
                ),
              ),
              // 显示对应内容
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Visibility(
                    visible: _selectedTabIndex == 0,
                    child: _buildContent('优惠内容'),
                  ),
                  Visibility(
                    visible: _selectedTabIndex == 1,
                    child: _buildContent('品牌介绍内容'),
                  ),
                  Visibility(
                    visible: _selectedTabIndex == 2,
                    child: _buildContent('用户评价内容'),
                  ),
                ],
              ),
              const SizedBox(height: 30.0),

              // 第三部分
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  color: const Color.fromRGBO(248, 234, 229, 1.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // 在这里添加点击后触发的功能
                          },
                          child: Text(
                            '问大家(${widget.merchant.question.length})', // 注意这里是常量字符串
                            style: const TextStyle(fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                        ),
                        const Spacer(), // 弹性空间
                        IconButton(
                          icon: const Icon(Icons.arrow_forward_ios),
                          onPressed: () {
                            // 查看问大家的功能
                          },
                          color: Colors.black,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.0), // 添加间距
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // 在这里添加点击后触发的功能
                          },
                          child:  Text(
                            widget.merchant.question[0],
                            style: const TextStyle(
                              fontSize: 18.0, // 调整字体大小
                              fontWeight: FontWeight.bold,
                              color: Colors.black, // 设置文本颜色为黑色
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // 在这里添加点击后触发的功能
                          },
                          child: Text(
                            '${widget.merchant.answer[0].length}个回答',
                            style: const TextStyle(
                              fontSize: 16.0, // 调整字体大小
                              color: Colors.black, // 设置文本颜色为黑色
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.0), // 添加间距
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // 在这里添加点击后触发的功能
                          },
                          child:  Text(
                            widget.merchant.question[1],
                            style: const TextStyle(
                              fontSize: 18.0, // 调整字体大小
                              fontWeight: FontWeight.bold,
                              color: Colors.black, // 设置文本颜色为黑色
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // 在这里添加点击后触发的功能
                          },
                          child: Text(
                            '${widget.merchant.answer[1].length}个回答',
                            style: const TextStyle(
                              fontSize: 16.0, // 调整字体大小
                              color: Colors.black, // 设置文本颜色为黑色
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height:30),
            ],
          ),
        ),
      ),

      //整个页面底部
      bottomNavigationBar: Container(
        height: 84.0, // 设置底部导航栏的高度
        decoration: BoxDecoration(
          color: const Color.fromRGBO(129, 92, 75, 1.0), // 底部背景颜色
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // 将按钮放置在两端
          children: [
            //电话按钮
            SizedBox( // 调整左边距离
              width: 80.0,
              child: ElevatedButton(
                onPressed: () {
                  // 点击电话按钮的功能
                },
                style: ElevatedButton.styleFrom(
                  primary: const Color.fromRGBO(129, 92, 75, 1.0), // 按钮背景色
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // 圆角
                  ),
                ),
                child: const Column( // 将图标和文本放在一个垂直布局中
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.phone_in_talk_outlined,
                      color: Color.fromRGBO(238, 214, 170, 1.0),
                      size: 40,
                    ),
                    Text(
                      '电话',
                      style: TextStyle(
                        color: Color.fromRGBO(238, 214, 170, 1.0),
                        fontSize: 15.0,
                        fontWeight: FontWeight.bold, // 文本加粗
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // 在线咨询按钮
            Expanded( // 增加在线咨询按钮的宽度，使其填充剩余空间
              child: ElevatedButton(
                onPressed: () {
                  // 点击在线咨询按钮的功能
                },
                style: ElevatedButton.styleFrom(
                  primary: const Color.fromRGBO(238, 214, 170, 1.0), // 按钮背景色
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0), // 圆角
                  ),
                ),
                child: const Text(
                  '在线咨询',
                  style: TextStyle(
                    color: Color.fromRGBO(129, 92, 75, 1.0), // 文本颜色
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold, // 文本加粗
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20.0), // 调整右边距离
          ],
        ),
      ),
    );
  }

  // 构建标签按钮
  Widget _buildTagButton(String text, int index, IconData icon) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Stack(
        children: [
          Container(
            width: MediaQuery
                .of(context)
                .size
                .width / 3,
            height: 60.0,
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            decoration: BoxDecoration(
              color: _selectedTabIndex == index
                  ? const Color.fromRGBO(224, 236, 238, 1.0)
                  : const Color.fromRGBO(150, 104, 87, 1.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: _selectedTabIndex == index ? Colors.blue : const Color
                      .fromRGBO(245, 231, 227, 1.0),
                ),
                const SizedBox(width: 5.0),
                Text(
                  text,
                  style: TextStyle(
                    color: _selectedTabIndex == index
                        ? Colors.blue
                        : const Color.fromRGBO(245, 231, 227, 1.0),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 4,
              color: _selectedTabIndex == index ? Colors.blue : const Color
                  .fromRGBO(150, 104, 87, 1.0),
            ),
          ),
        ],
      ),
    );
  }

  // 构建内容区域
  Widget _buildContent(String content) {
    switch (content) {
      case '优惠内容':
        return _buildPromotionsContent();
      case '品牌介绍内容':
        return _buildBrandIntroductionContent();
      case '用户评价内容':
        return _buildUserReviewsContent();
      default:
        return Container(); // 默认返回一个空的容器
    }
  }

  //优惠内容区域拓展
  Widget _buildPromotionsContent() {
    // 构建服务卡片列表
    List<Widget> promotionCards1 = [
      // 卡片1内容
      _buildPromotionCard(
          'images/5X/GroomService01.jpg',
          '宠物时尚大片：打造高级造型，展现宠物的奢华品味',
          '99',
          '3.0',
          '330',
          '500',
          '321',
          '19',
          '预约'),
      _buildPromotionCard(
          'images/5X/GroomService02.jpg',
          '清爽一夏，宠物洗护全方位，呵护健康毛发，让宠物更可爱',
          '30',
          '5.5',
          '54',
          '1000',
          '24',
          '1',
          '预约'),
      _buildPromotionCard(
          'images/5X/GroomService03.jpg',
          '宠物体检：关爱宠物健康，预防疾病，定期体检',
          '30',
          '5.5',
          '54',
          '1000',
          '24',
          '1',
          '预约'),
    ];
    // 构建优惠卡片列表
    List<Widget> promotionCards2 = [
      // 卡片2内容
      _buildPromotionCard(
          'images/5X/Food01.jpg',
          '牛肉+米饭配方犬罐头Natural系列100g',
          '99',
          '3.0',
          '330',
          '500',
          '321',
          '19',
          '抢购'),
      _buildPromotionCard(
          'images/5X/Commodity05.png',
          'LumaMix 四季轻薄原创猫咪可爱口水巾宠物衣服伊丽莎白圈驱虫',
          '30',
          '5.5',
          '54',
          '1000',
          '24',
          '1',
          '抢购'),
      _buildPromotionCard(
          'images/5X/Food02.jpg',
          '鸡肉慕斯配方狗罐头95g',
          '30',
          '3.0',
          '100',
          '200',
          '70',
          '2',
          '抢购'),
      _buildPromotionCard(
          'images/5X/Food03.jpg',
          '健胃益肠膳食犬罐头100g',
          '165',
          '5.5',
          '300',
          '1000',
          '135',
          '1',
          '抢购'),
      _buildPromotionCard(
          'images/5X/Food04.jpg',
          '牛肉味犬罐头 ONE CARE系列100g*3个',
          '36',
          '4.0',
          '60',
          '100',
          '24',
          '1',
          '抢购'),
      _buildPromotionCard(
          'images/5X/Commodity06.jpg',
          '柴犬柯基狗狗衣服春夏天背心薄款防掉毛防脏防晒中大型犬无袖马甲',
          '36',
          '4.0',
          '60',
          '900',
          '24',
          '1',
          '抢购'),
    ];
    bool showAllCards = true; // 记录是否显示全部卡片

    // // 查看更多按钮
    // Widget viewMoreButton = ElevatedButton(
    //   onPressed: () {
    //     // 更新showAllCards为true，以显示全部卡片
    //     setState(() {
    //       showAllCards = true;
    //     });
    //   },
    //   style: ElevatedButton.styleFrom(
    //     primary: Colors.transparent, // 设置按钮底色为透明
    //     shadowColor: Colors.transparent, // 去除按钮的阴影效果
    //   ),
    //   child: Row(
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       Text(
    //         '查看更多${promotionCards.length - 3}个优惠',
    //         style: const TextStyle(
    //           color: Color.fromRGBO(129, 92, 75, 1.0),
    //           fontSize: 20.0, // 设置字体大小
    //           fontWeight: FontWeight.bold,
    //         ),
    //       ),
    //       const Icon(
    //         Icons.keyboard_arrow_down,
    //         color: Color.fromRGBO(129, 92, 75, 1.0),
    //         size: 32, // 设置图标大小
    //       ),
    //     ],
    //   ),
    // );

    // 默认只显示最上面三张卡片
    List<Widget> displayedCards1 = showAllCards ? promotionCards1 : promotionCards1
        .sublist(0, 3);
    List<Widget> displayedCards2 = showAllCards ? promotionCards2 : promotionCards2
        .sublist(0, 3);

    // 使用 Column 包裹卡片和按钮
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromRGBO(245, 231, 227, 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8), // 添加垂直间距
              // 调整文本“优惠”与页面左边缘的间距
              const Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Text(
                  '服务',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8), // 添加垂直间距
              // 将卡片和按钮放置在一个容器内，并设置背景颜色
              Container(
                margin: const EdgeInsets.fromLTRB(10.0, 4.0, 10.0, 16.0),
                // 添加卡片容器与最外层容器的间距
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(234, 209, 201, 1.0), // 设置容器背景颜色
                  borderRadius: BorderRadius.circular(16.0), // 圆角边框
                ),
                //padding: const EdgeInsets.all(8.0), // 添加内边距
                padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
                child: Column(
                  children: [
                    // 卡片列表
                    Column(
                      children: displayedCards1,
                    ),
                    const SizedBox(height: 8), // 添加垂直间距
                    // // 查看更多按钮
                    // viewMoreButton,
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8), // 添加垂直间距
              // 调整文本“优惠”与页面左边缘的间距
              const Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Text(
                  '优惠',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8), // 添加垂直间距
              // 将卡片和按钮放置在一个容器内，并设置背景颜色
              Container(
                margin: const EdgeInsets.fromLTRB(10.0, 4.0, 10.0, 16.0),
                // 添加卡片容器与最外层容器的间距
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(234, 209, 201, 1.0), // 设置容器背景颜色
                  borderRadius: BorderRadius.circular(16.0), // 圆角边框
                ),
                //padding: const EdgeInsets.all(8.0), // 添加内边距
                padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
                child: Column(
                  children: [
                    // 卡片列表
                    Column(
                      children: displayedCards2,
                    ),
                    const SizedBox(height: 8), // 添加垂直间距
                    // // 查看更多按钮
                    // viewMoreButton,
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 构建优惠卡片
  Widget _buildPromotionCard(String imageUrl,String title,String price,String discount,String popPrice,String sales,String arbitrage,String hours,String str) {
    return Container(
      height: 150.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(248, 234, 229, 1.0), // 卡片背景颜色
        borderRadius: BorderRadius.circular(18.0), // 圆角边框
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2), // 阴影向下偏移2单位
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //左侧图片
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                height: 85, // 调整图片高度
                child: ClipRRect( // 使用ClipRRect组件来实现圆角效果
                  borderRadius: BorderRadius.circular(4.0), // 圆角半径
                  child: Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 18), // 添加水平间距
          // 右侧内容
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 主标题
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                //const SizedBox(height: 8), // 添加垂直间距
                // 按钮“抢购”
                Container(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: 65,
                    height: 25,
                    child: ElevatedButton(
                      onPressed: () {
                        // 按钮功能

                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        primary: const Color.fromRGBO(241, 171, 113, 1.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                      ),
                      child: Text(
                        str,
                        style: const TextStyle(color: Colors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                //const SizedBox(height: 8), // 添加垂直间距
                // 价格和销量
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          '¥$price',
                          style: const TextStyle(fontSize: 23, color: Color.fromRGBO(
                              129, 92, 75, 1.0)),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(248, 234, 229, 1.0),
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(color: const Color.fromRGBO(
                                129, 92, 75, 1.0)), // 设置边框颜色
                          ),
                          child: Text(
                            '$discount折',
                            style: const TextStyle(fontSize: 14,
                                color: Color.fromRGBO(129, 92, 75, 1.0)),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '¥$popPrice',
                          style: const TextStyle(fontSize: 15,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough),
                        ),
                      ],
                    ),
                    Text(
                      '年售$sales+',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 160, // 标签宽度
                          height: 22, // 标签高度
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 2.0),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(185, 137, 114, 1.0),
                            // 棕色背景
                            borderRadius: BorderRadius.circular(12.0),
                            // 圆角
                            border: Border.all(color: const Color.fromRGBO(
                                185, 137, 114, 1.0)), // 边框颜色
                          ),
                        ),
                        Positioned(
                          left: 0,
                          child: Container(
                            width: 80,
                            // 左半部分宽度
                            height: 22,
                            // 标签高度
                            padding: const EdgeInsets.symmetric(horizontal: 8.0,
                                vertical: 2.0),
                            decoration: const BoxDecoration(
                              color: Color.fromRGBO(185, 137, 114, 1.0), // 背景色
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.0), // 左上角圆角
                                bottomLeft: Radius.circular(12.0), // 左下角圆角
                              ),
                            ),
                            child: const Text(
                              '特惠促销',
                              style: TextStyle(
                                  fontSize: 14, color: Colors.black),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: Container(
                            width: 80,
                            // 右半部分宽度
                            height: 22,
                            // 标签高度
                            padding: const EdgeInsets.symmetric(horizontal: 8.0,
                                vertical: 2.0),
                            decoration: const BoxDecoration(
                              color: Color.fromRGBO(248, 234, 229, 1.0), // 背景色
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(12.0), // 右上角圆角
                                bottomRight: Radius.circular(12.0), // 右下角圆角
                              ),
                            ),
                            child: Text(
                              '共省¥$arbitrage',
                              style: const TextStyle(fontSize: 14,
                                  color: Color.fromRGBO(129, 92, 75, 1.0)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$hours小时前有人购买',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //品牌介绍内容区域拓展
  Widget _buildBrandIntroductionContent() {
    // TODO: 构建圆角卡片内容，医师卡片列表，及左右滑动功能
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromRGBO(245, 231, 227, 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 第一行最左侧黑色字体的文本“品牌介绍”
          Row(
            children: [
              const Text(
                '  品牌介绍',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Spacer(), // 添加弹性空间
              // 向右箭头按钮
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {
                  // 向右箭头按钮的功能
                },
              ),
            ],
          ),
          // 圆角卡片
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 12.0),
            elevation: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0), // 这里也需要设置圆角半径
                color: const Color.fromRGBO(234, 209, 201, 1.0),
              ),
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 图片与标题部分
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 左侧图片
                      Container(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width * 0.3, // 左侧宽度占比
                        height: 120, // 图片高度
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.0),
                          image: const DecorationImage(
                            image: AssetImage('images/5X/Environment01.jpg'), // 本地图片路径
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12), // 左侧图片与右侧内容间距
                      // 右侧标题与打勾图标
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 8), // 标题与卡片上边缘间距
                            Text(
                              '猫的偶宠物美容院',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 8), // 标题与打勾图标间距
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline, size: 22,
                                    color: Color.fromRGBO(129, 92, 75, 1.0)),
                                SizedBox(width: 4), // 图标与文本间距
                                Text(
                                  '洗牙',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color.fromRGBO(
                                        129, 92, 75, 1.0), // 棕色文本
                                  ),
                                ),
                                SizedBox(width: 12), // 文本间距
                                Icon(Icons.check_circle_outline, size: 22,
                                    color: Color.fromRGBO(129, 92, 75, 1.0)),
                                SizedBox(width: 4),
                                Text(
                                  '宠物洗护',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color.fromRGBO(129, 92, 75, 1.0),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Icon(Icons.check_circle_outline, size: 22,
                                    color: Color.fromRGBO(129, 92, 75, 1.0)),
                                SizedBox(width: 4),
                                Text(
                                  '毛发护理',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color.fromRGBO(129, 92, 75, 1.0),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.grey), // 灰色分隔线
                  // 下方文本与箭头图标
                  Row(
                    children: [
                      const Text(
                        '其他3家分店',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(), // 文本与箭头图标间的弹性空间
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 20),
                        onPressed: () {
                          // 点击箭头按钮的功能
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4), // 添加垂直间距
          // 添加环境文本
          const Padding(
            padding: EdgeInsets.only(left: 8, top: 8),
            child: Text(
              ' 环境',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          // 添加可左右滑动的卡片列表
          Container(
            margin: const EdgeInsets.fromLTRB(10.0, 4.0, 10.0, 16.0),
            // 增加卡片列表与外部容器四个边缘的间距
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0), // 修改外部容器为圆角
              color: const Color.fromRGBO(234, 209, 201, 1.0), // 修改外部容器底色
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const SizedBox(width: 10),
                  // 第一个医师卡片
                  _buildDoctorCard(
                    'images/5X/GroomEnvironment01.jpg',
                  ),
                  // 第二个医师卡片
                  _buildDoctorCard(
                    'images/5X/GroomEnvironment02.jpg',
                  ),
                  // 第三个医师卡片
                  _buildDoctorCard(
                    'images/5X/GroomEnvironment03.jpg',
                  ),
                  // 第四个医师卡片
                  _buildDoctorCard(
                    'images/5X/GroomEnvironment04.jpg',
                  ),
                  // 第五个医师卡片
                  _buildDoctorCard(
                    'images/5X/GroomEnvironment05.jpg',
                  ),
                  // 第六个医师卡片
                  _buildDoctorCard(
                    'images/5X/GroomEnvironment06.jpg',
                  ),
                  // 添加其他环境卡片...
                  const SizedBox(width: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //医师卡片设计
  Widget _buildDoctorCard(String imagePath) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4), // 减小卡片之间的间距
      width: MediaQuery
          .of(context)
          .size
          .width * 0.6, // 减小卡片的大小
      child: Card(
        margin: const EdgeInsets.fromLTRB(1.0, 30.0, 1.0, 30.0),
        elevation: 3,
        color: const Color.fromRGBO(245, 231, 227, 1.0), // 设置卡片底色
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 上半部分图片
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  //用户评价内容区域拓展
  Widget _buildUserReviewsContent() {
    int userCount = widget.merchant.userName.length; // 获取商家数据表的用户名列表的元素个数
    return Container(
      color: const Color.fromRGBO(234, 209, 201, 1.0), // 背景
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 用户评价标题及评论总数
          Row(
            children: [
              Text(
                '  用户评价($userCount)', // 注意这里是常量字符串
                style: const TextStyle(fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              const Spacer(), // 弹性空间
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {
                  // 查看全部评价的功能
                },
                color: Colors.black,
              ),
            ],
          ),
          Container(
            color: const Color.fromRGBO(245, 231, 227, 1.0), // 背景
            padding: const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 标签栏
                SizedBox(
                  height: 30, // 设置标签栏的高度
                  child: ListView(
                    scrollDirection: Axis.horizontal, // 设置水平滚动
                    children: [
                      const SizedBox(width: 8), // 左边的间距
                      _buildTag('医院好'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('服务热情'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('大夫赞'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('环境很好'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('性价比高'),
                      const SizedBox(width: 8), // 右边的间距
                    ],
                  ),
                ),
                const SizedBox(height: 4), // 垂直间距
                // 用户评论
                _buildUserReviewCard(widget.merchant, 0, context),
                const SizedBox(height: 4), // 垂直间距
                _buildUserReviewCard(widget.merchant, 1, context),
                const SizedBox(height: 4), // 垂直间距
                // 查看全部评价按钮
                Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        // 查看全部评价的功能
                      },
                      child: const Text(
                        '查看全部评价',
                        style: TextStyle(fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.arrow_forward_ios),
                      onPressed: () {
                        // 向右箭头按钮的功能
                      },
                      color: Colors.black,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 构建标签
  Widget _buildTag(String text) {
    return Container(
      // 不设置宽度，让宽度自适应文本内容
      height: 20, // 设置标签的高度
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(171, 139, 128, 1.0), // 标签背景色
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Center( // 使用Center widget来让文本居中
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center, // 设置文本居中
        ),
      ),
    );
  }

  // 构建用户评论卡片
  Widget _buildUserReviewCard(Merchant merchant, int index, BuildContext context) {
    String username = widget.merchant.userName[index]; // 获取商家数据表中指定索引的商家用户名
    int rating = widget.merchant.userScore[index]; // 获取商家数据表中指定索引的商家评分
    String comment = widget.merchant.userReview[index]; // 获取商家数据表中指定索引的商家评论内容
    List<String> imagePaths = widget.merchant
        .userImage[index]; // 获取商家数据表中指定索引的商家评论图片路径列表
    return Container(
      color: const Color.fromRGBO(245, 231, 227, 1.0), // 背景颜色
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: MediaQuery
                  .of(context)
                  .size
                  .width * 0.2,
              child: ClipOval(
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(imagePaths[0]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        username,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        "2天前",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                  Row(
                    children: List.generate(
                      rating,
                          (index) =>
                      const Icon(Icons.star, color: Colors.amber, size: 24),
                    ),
                  ),
                  Text(
                    comment,
                    style: const TextStyle(fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  InkWell(
                    onTap: () {
                      // 点击全文按钮的功能
                    },
                    child: Container(
                      padding: EdgeInsets.zero,
                      child: const Text(
                        '全文',
                        style: TextStyle(color: Colors.blue, fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Image.asset(
                        imagePaths[1],
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 6),
                      Image.asset(
                        imagePaths[2],
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 6),
                      Image.asset(
                        imagePaths[3],
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
