import 'package:flutter/material.dart';

import '../bottom/shoppingCart/ShoppingCartPage.dart';

class ProductDetailsPage extends StatefulWidget {
  final String title;
  final double Rating;
  final String Description;
  final String imageUrl;
  final double productPrice;

  const ProductDetailsPage({
    required this.title,
    required this.Rating,
    required this.Description,
    required this.imageUrl,
    required this.productPrice,
    Key? key,
  }) : super(key: key);

  @override
  _ProductDetailsPageState createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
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
              Container(
                margin: const EdgeInsets.only(top: 20.0),
                child: Card(
                  color: const Color.fromRGBO(245, 231, 227, 1.0),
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
                      Stack(
                        children: [
                          Container(
                            height: 400.0,
                            decoration:  BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(15.0),
                                bottomRight: Radius.circular(15.0),
                              ),
                              // Image.network can be used if image is fetched from network
                              // Image.asset can be used if image is bundled with the app
                              image: DecorationImage(
                                image: AssetImage(widget.imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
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
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                            ),
                          ),
                          // Add other positioned widgets here
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14.0, 16.0, 16.0, 0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              widget.title,
                              style: const TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                for (int i = 0; i < widget.Rating.toInt(); i++)
                                  const Icon(
                                    Icons.star,
                                    color: Color.fromRGBO(234, 202, 101, 1.0),
                                    size: 20,
                                  ),
                                for (int i = widget.Rating.toInt(); i < 5; i++)
                                  const Icon(
                                    Icons.star_outline,
                                    color: Color.fromRGBO(234, 202, 101, 1.0),
                                    size: 20,
                                  ),
                                const SizedBox(width: 8.0),
                                Text(
                                  '${widget.Rating}分',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8.0),
                         Row(
                          children: [
                            Text(
                              '价格: ¥${widget.productPrice.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 24.0,
                              ),
                             ),
                          ],
                        ),
                            const SizedBox(height: 10.0),
                            Text(
                              widget.Description,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16.0),
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(150, 104, 87, 1.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildTagButton('评价',Icons.rate_review),
                    ),
                    const SizedBox(width:250.0),
                  ],
                ),
              ),
              // 显示对应内容
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Visibility(
                    child: _buildContent('用户评价内容'),
                  ),
                ],
              ),
              const SizedBox(height: 30.0),
            ],
          ),
        ),
      ),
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ShoppingCartScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  primary: const Color.fromRGBO(238, 214, 170, 1.0), // 按钮背景色
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0), // 圆角
                  ),
                ),
                child: const Text(
                  '加入购物车',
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
  Widget _buildTagButton(String text, IconData icon) {
    return InkWell(
      child: Stack(
        children: [
          Container(
            width: MediaQuery
                .of(context)
                .size
                .width ,
            height: 60.0,
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            decoration: const BoxDecoration(
              color:  Color.fromRGBO(224, 236, 238, 1.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color:  Colors.blue,
                ),
                const SizedBox(width: 5.0),
                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.blue,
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
              color:Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(String content) {
    return Container(
      color: const Color.fromRGBO(234, 209, 201, 1.0), // 背景
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 用户评价标题及评论总数
          Row(
            children: [
              const Text(
                '  用户评价', // 注意这里是常量字符串
                style: TextStyle(fontSize: 20,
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
                      _buildTag('好用'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('服务热情'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('大夫赞'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('很好'),
                      const SizedBox(width: 12), // 标签之间的间距
                      _buildTag('性价比高'),
                      const SizedBox(width: 8), // 右边的间距
                    ],
                  ),
                ),
                const SizedBox(height: 4), // 垂直间距
                // 用户评论
                _buildUserReviewCard(),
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
}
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

Widget _buildUserReviewCard() {
  List<Map<String, dynamic>> reviews = [
    {
      'username': '汪星人',
      'rating': 5,
      'comment': '服务很热情',
      'avatarPath': 'images/chat_images/img8.png',
    },
    {
      'username': '喵星人',
      'rating': 4,
      'comment': '好用',
      'avatarPath': 'images/chat_images/img7.png',
    },
  ];

  return Column(
    children: reviews.map((review) {
      String username = review['username'] ?? ''; // Username
      int rating = review['rating'] ?? 0; // Rating
      String comment = review['comment'] ?? ''; // Comment
      String avatarPath = review['avatarPath'] ?? ''; // Avatar path

      return Container(
        color: const Color.fromRGBO(245, 231, 227, 1.0), // Background color
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User avatar
              CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(avatarPath),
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
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "2 days ago",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                    Row(
                      children: List.generate(
                        rating,
                            (index) => const Icon(Icons.star, color: Colors.amber, size: 24),
                      ),
                    ),
                    Text(
                      comment,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    InkWell(
                      onTap: () {
                        // Functionality for clicking "Read More" button
                      },
                      child: Container(
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }).toList(),
  );
}


