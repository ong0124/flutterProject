import 'dart:async';

import 'package:app/screens/boarding_page/shopPage2.dart';
import 'package:flutter/material.dart';

import '../../top/SearchBar.dart';
import '../bottom/BottomNavigationWidget.dart';
import 'shopdata.dart';

// 宠物寄宿功能首页
class ShopHomePage extends StatefulWidget {
  const ShopHomePage({required Key key}) : super(key: key);

  @override
  _ShopHomePageState createState() => _ShopHomePageState();
}

class _ShopHomePageState extends State<ShopHomePage> {
  int _currentIndex = 0; // 用于跟踪当前选中的底部导航项
  int _timerIndex = 0;
  final List<String> _imageList = [
    'images/5X/boarding1.jpg',
    'images/5X/boarding2.jpg',
    'images/5X/boarding3.jpg',
  ];
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }
  @override
  void dispose() {
    // Dispose the timer when the widget is disposed to prevent memory leaks
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    // Set up a timer to switch images every 5 seconds
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        // Increment index and loop back to the start if necessary
        _timerIndex = (_timerIndex + 1) % _imageList.length;
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body:
      Container(
        color: const Color.fromRGBO(234, 209, 201, 1.0), // 设置整个页面的背景颜色
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              //第一部分
              Padding(
                padding: const EdgeInsets.fromLTRB(2.0, 30.0, 8.0, 0.0),
                // 调整左右边距和顶部边距
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    // 返回按钮
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new,
                          color: Color.fromRGBO(129, 92, 75, 1.0)),
                      // 左箭头图标，颜色为文本颜色
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const Text(
                      '寄宿',
                      style: TextStyle(
                        color: Color.fromRGBO(129, 92, 75, 1.0),
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15.0), //寄宿与搜索栏的间距
                        child: Container(
                          height: 35.0,
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(150, 104, 87, 1.0),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Expanded(
                                child: CustomSearchBar(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // 第二部分
              Padding(
                padding: const EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: () {
                        // 热门功能
                      },
                      style: ElevatedButton.styleFrom(
                        primary: const Color.fromRGBO(245, 231, 227, 1.0),
                        // 设置按钮背景颜色
                        onPrimary: const Color.fromRGBO(129, 92, 75, 1.0),
                        // 设置按钮文字颜色
                        minimumSize: const Size(25, 25), // 设置按钮最小尺寸
                      ),
                      child: const Text('热门'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // 定位功能
                      },
                      style: ElevatedButton.styleFrom(
                        primary: const Color.fromRGBO(245, 231, 227, 1.0),
                        // 设置按钮背景颜色
                        onPrimary: const Color.fromRGBO(129, 92, 75, 1.0),
                        // 设置按钮文字颜色
                        minimumSize: const Size(25, 25), // 设置按钮最小尺寸
                      ),
                      child: const Text('定位'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // 预定功能
                      },
                      style: ElevatedButton.styleFrom(
                        primary: const Color.fromRGBO(245, 231, 227, 1.0),
                        // 设置按钮背景颜色
                        onPrimary: const Color.fromRGBO(129, 92, 75, 1.0),
                        // 设置按钮文字颜色
                        minimumSize: const Size(25, 25), // 设置按钮最小尺寸
                      ),
                      child: const Text('预定'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // 遛狗功能
                      },
                      style: ElevatedButton.styleFrom(
                        primary: const Color.fromRGBO(245, 231, 227, 1.0),
                        // 设置按钮背景颜色
                        onPrimary: const Color.fromRGBO(129, 92, 75, 1.0),
                        // 设置按钮文字颜色
                        minimumSize: const Size(25, 25), // 设置按钮最小尺寸
                      ),
                      child: const Text('遛狗'),
                    ),
                  ],
                ),
              ),
              // 第三部分
              Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 15.0),
                child: Container(
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: AssetImage(_imageList[_timerIndex]),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              // 第四部分
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15.0),
                // 添加最外部容器与页面边缘的间距
                height: 200,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(245, 231, 227, 1.0), // 修改背景颜色
                  borderRadius: BorderRadius.circular(20.0), // 添加圆角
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
                                  '更多专享优惠', // 按钮文本
                                  style: TextStyle(
                                    color: Color.fromRGBO(129, 92, 75, 1.0),
                                    // 按钮文本颜色
                                    fontSize: 16.0,
                                    // 按钮文本大小
                                    fontWeight: FontWeight.bold, // 文本加粗
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios, // 向右箭头图标
                                  color: Color.fromRGBO(129, 92, 75, 1.0),
                                  // 向右箭头颜色
                                  size: 18.0, // 向右箭头大小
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
                      height: 150,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(234, 209, 201, 1.0),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return const CardWidget(
                              imageUrl: "images/3X/Food01.jpg",
                              storeName: "宠物商店 | 2.5km",
                              discountText: "牛肉+米饭配方犬罐头Natural系列100g",
                              priceText: "¥ 9.9",
                              salesText: "1000+",
                            );
                          } else if (index == 1) {
                            return const CardWidget(
                              imageUrl: "images/3X/Food02.jpg",
                              storeName: "宠物商店 | 2.5km",
                              discountText: "鸡肉慕斯配方狗罐头95g",
                              priceText: "¥ 19.8",
                              salesText: "2000+",
                            );
                          } else if (index == 2) {
                            return const CardWidget(
                              imageUrl: "images/3X/Food03.jpg",
                              storeName: "宠物商店 | 2.5km",
                              discountText: "健胃益肠膳食犬罐头100g",
                              priceText: "¥ 18.8",
                              salesText: "100+",
                            );
                          } else if (index == 3) {
                            return const CardWidget(
                              imageUrl: "images/3X/Food04.jpg",
                              storeName: "宠物商店 | 2.5km",
                              discountText: "牛肉味犬罐头 ONE CARE系列100g*3个",
                              priceText: "¥ 60",
                              salesText: "1000+",
                            );
                          } else if (index == 4) {
                            return const CardWidget(
                              imageUrl: "images/3X/Food05.jpg",
                              storeName: "宠物商店 | 2.5km",
                              discountText: "香薰牛肉丁200g",
                              priceText: "¥ 39.9",
                              salesText: "3000+",
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              // 第五部分
              Padding(
                padding: const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 8.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: const Color.fromRGBO(245, 231, 227, 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.0),
                            topRight: Radius.circular(20.0),
                          ),
                          color: Color.fromRGBO(150, 104, 87, 1.0), // 设置背景颜色
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              // 将文本和按钮推到两端
                              children: [
                                const Text(
                                  '  全部',
                                  style: TextStyle(
                                    color: Color.fromRGBO(245, 231, 227, 1.0),
                                    fontSize: 16.0,
                                    //fontWeight: FontWeight.bold, // 字体加粗
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    // 添加您想要的功能
                                  },
                                  icon: const Icon(
                                    Icons.keyboard_arrow_down, size: 26.0,),
                                  // 向下的箭头按钮
                                  color: const Color.fromRGBO(
                                      245, 231, 227, 1.0), // 按钮颜色
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(top: 8.0), // 调整按钮与分隔线的距离
                        child: Column(
                          children: [
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(width: 10.0),
                                  ElevatedButton(
                                    onPressed: () {
                                      // 推荐功能
                                    },
                                    style: ElevatedButton.styleFrom(
                                      primary: const Color.fromRGBO(
                                          171, 139, 128, 1.0),
                                      onPrimary: const Color.fromRGBO(
                                          245, 231, 227, 1.0),
                                      minimumSize: const Size(25, 25),
                                    ),
                                    child: const Text('推荐',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  const SizedBox(width: 10.0),
                                  ElevatedButton(
                                    onPressed: () {
                                      // 健康防疫功能
                                    },
                                    style: ElevatedButton.styleFrom(
                                      primary: const Color.fromRGBO(
                                          171, 139, 128, 1.0),
                                      onPrimary: const Color.fromRGBO(
                                          245, 231, 227, 1.0),
                                      minimumSize: const Size(25, 25),
                                    ),
                                    child: const Text('健康防疫',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  const SizedBox(width: 10.0),
                                  ElevatedButton(
                                    onPressed: () {
                                      // 宠物绝育功能
                                    },
                                    style: ElevatedButton.styleFrom(
                                      primary: const Color.fromRGBO(
                                          171, 139, 128, 1.0),
                                      onPrimary: const Color.fromRGBO(
                                          245, 231, 227, 1.0),
                                      minimumSize: const Size(25, 25),
                                    ),
                                    child: const Text('宠物绝育',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  const SizedBox(width: 10.0),
                                  ElevatedButton(
                                    onPressed: () {
                                      // 生病就医功能
                                    },
                                    style: ElevatedButton.styleFrom(
                                      primary: const Color.fromRGBO(
                                          171, 139, 128, 1.0),
                                      onPrimary: const Color.fromRGBO(
                                          245, 231, 227, 1.0),
                                      minimumSize: const Size(25, 25),
                                    ),
                                    child: const Text('生病就医',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  const SizedBox(width: 10.0),
                                  ElevatedButton(
                                    onPressed: () {
                                      // 日常清洁功能
                                    },
                                    style: ElevatedButton.styleFrom(
                                      primary: const Color.fromRGBO(
                                          171, 139, 128, 1.0),
                                      onPrimary: const Color.fromRGBO(
                                          245, 231, 227, 1.0),
                                      minimumSize: const Size(25, 25),
                                    ),
                                    child: const Text('日常清洁',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery
                            .of(context)
                            .size
                            .height * 0.5,
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: merchants.length,
                          itemBuilder: (BuildContext context, int index) {
                            Merchant merchant = merchants[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => SpecificMerchantPage(merchant)),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Card(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color.fromRGBO(
                                          234, 209, 201, 1.0),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: Row(
                                      children: <Widget>[
                                        Container(
                                          width: 120,
                                          height: 130,
                                          margin: const EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                  merchants[index].image01),
                                              fit: BoxFit.cover,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                                8.0),
                                          ),
                                        ),
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                                8.0, 0.0, 8.0, 0.0),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: <Widget>[
                                                Text(
                                                  merchant.name,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18.0,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: <Widget>[
                                                    const Icon(
                                                      Icons.star,
                                                      color: Colors.orange,
                                                      size: 20,
                                                    ),
                                                    Text(
                                                      merchant.rating
                                                          .toString(),
                                                      style: const TextStyle(
                                                        color: Color.fromRGBO(
                                                            236, 93, 3, 1.0),
                                                        fontSize: 10,
                                                      ),
                                                    ),
                                                    Text(
                                                      '   月售${merchant
                                                          .sales}+   人均¥${merchant
                                                          .averagePrice}',
                                                      style: const TextStyle(
                                                        color: Color.fromRGBO(
                                                            143, 142, 142, 1.0),
                                                        fontSize: 10,
                                                        fontWeight: FontWeight
                                                            .bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '起送 ¥${merchant
                                                      .starting}  配送 约¥${merchant
                                                      .delivery}',
                                                  style: const TextStyle(
                                                    color: Color.fromRGBO(
                                                        143, 142, 142, 1.0),
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Row(
                                                  children: merchant.tags1.map((
                                                      tag) =>
                                                  [
                                                    _buildTag(tag),
                                                    const SizedBox(width: 5.0),
                                                    // 在标签之间添加水平间距
                                                  ])
                                                      .expand((list) => list)
                                                      .toList(),
                                                ),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: merchant.tags2.map((
                                                      tag) =>
                                                  [
                                                    _buildRedOutlineTag(tag),
                                                    const SizedBox(width: 5.0),
                                                    // 在标签之间添加水平间距
                                                  ])
                                                      .expand((list) => list)
                                                      .toList(),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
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
      ),
      //底部导航按钮
      bottomNavigationBar: BottomNavigationWidget(),
    );
  }
}
//创建标签1
Widget _buildTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: const Color.fromRGBO(150, 104, 87, 1.0),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Text(
      text,
      style: const TextStyle(color: Color.fromRGBO(245, 231, 227, 1.0), fontSize: 12, fontWeight: FontWeight.bold),
    ),
  );
}
//创建标签2
Widget _buildRedOutlineTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      //border: Border.all(color: const Color.fromRGBO(150, 104, 87, 1.0)),
      color: const Color.fromRGBO(168, 126, 111, 1.0),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Text(
      text,
      style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
    ),
  );
}
//优惠卡片
class CardWidget extends StatefulWidget {
  final String imageUrl;
  final String storeName;
  final String discountText;
  final String priceText;
  final String salesText;

  const CardWidget({super.key,
    required this.imageUrl,
    required this.storeName,
    required this.discountText,
    required this.priceText,
    required this.salesText,
  });

  @override
  _CardWidget createState() => _CardWidget();
}
class _CardWidget extends State<CardWidget> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        7.5, 10.0, 7.5, 10.0,
      ),
      child: GestureDetector(
        onTap: () {
          // 点击卡片触发功能
        },
        child: Container(
          width: 100,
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
              // 图片部分
              Expanded(
                flex: 1,
                child: Stack(
                  children: [
                    // 图片
                    Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(widget.imageUrl),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),
                      ),
                    ),
                    // 文本框
                    Positioned(
                      bottom: 5,
                      left: 3,
                      right: 3,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(16.0),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: Colors.white,
                              size: 10,
                            ),
                            Text(
                              widget.storeName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // 标题部分
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //SizedBox(height: 3),
                      Text(
                        widget.discountText,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      //SizedBox(height: 5),
                      Text(
                        widget.priceText,
                        style: const TextStyle(
                          color: Color.fromRGBO(211, 101, 55, 1.0),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      //SizedBox(height: 5),
                      Text(
                        "月销${widget.salesText}",
                        style: const TextStyle(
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
  }
}