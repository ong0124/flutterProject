import 'package:flutter/material.dart';

class ItemTrackPage extends StatefulWidget {
  const ItemTrackPage({super.key});

  @override
  _ItemTrackPageState createState() => _ItemTrackPageState();
}

class _ItemTrackPageState extends State<ItemTrackPage> {
  int _selectedIndex = 0; // 当前选定的按钮索引，默认为第一个按钮0

  void _onButtonPressed(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(245, 225, 220, 1.0),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new,
              color: Color.fromRGBO(129, 92, 75, 1.0)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Container(
            height: 35.0,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(18.0),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    // 实现搜索功能
                  },
                  color: const Color.fromRGBO(189, 172, 166, 1.0),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 15.0),
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: '搜索订单',
                        hintStyle: TextStyle(
                          color: Color.fromRGBO(189, 172, 166, 1.0),
                          fontWeight: FontWeight.bold,
                        ),
                        border: InputBorder.none,
                      ),
                      onChanged: (text) {
                        // 根据内容搜索商家数据
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: const Color.fromRGBO(245, 225, 220, 1.0),
      body: ListView(
        children: [
          const SizedBox(height: 4),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                6,
                    (index) {
                  List<String> buttonTexts = [
                    "全部",
                    "待付款",
                    "待发货",
                    "待收货",
                    "退款/售后",
                    "待评价",
                  ];
                  return _buildButton(index, buttonTexts[index]);
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          //页面选择
           _buildContent(),
          //推荐商品
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0), // 圆角
              color: const Color.fromRGBO(245, 225, 220, 1.0),
            ),
            margin: const EdgeInsets.symmetric(vertical: 40.0), // 与页面底部的间距
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10.0),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Center( // 使用Center组件来使整体内容居中
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center, // 水平居中
                        children: <Widget>[
                          Text(
                            '--',
                            style: TextStyle(
                              fontSize: 22.0,
                              color: Color.fromRGBO(129, 92, 75, 1.0),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.favorite,
                            color: Color.fromRGBO(129, 92, 75, 1.0),
                            size: 25.0,
                          ),
                          Text(
                            '你可能还喜欢--',
                            style: TextStyle(
                              fontSize: 22.0,
                              color: Color.fromRGBO(129, 92, 75, 1.0),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      )
                  ),
                ),
                const SizedBox(height: 15.0),
                // 布局两行，每行两个卡片
                Row(
                  children: [
                    const SizedBox(width: 20.0),
                    Expanded(
                      child: _buildClickableCardWithImageAndText(imageUrl: 'images/3X/Commodity02.jpg', title: '网易天成 全价冻干生骨肉三拼猫粮🐱',),
                    ),
                    const SizedBox(width: 16.0), // 卡片之间的间距
                    Expanded(
                      child: _buildClickableCardWithImageAndText(imageUrl: 'images/3X/Service01.jpg', title: '猫咪零食猫条营养增肥小猫罐头幼猫小鱼干',),
                    ),
                    const SizedBox(width: 20.0),
                  ],
                ),
                const SizedBox(height: 20.0), // 两行卡片之间的间距
                Row(
                  children: [
                    const SizedBox(width: 20.0),
                    Expanded(
                      child: _buildClickableCardWithImageAndText(imageUrl: 'images/3X/Note01.jpg', title: 'WOWO猫粮喔喔猫粮生骨肉幼猫奶糕',),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: _buildClickableCardWithImageAndText(imageUrl: 'images/3X/Commodity03.jpg', title: '皇家royal canin K36幼猫猫粮10kg',),
                    ),
                    const SizedBox(width: 20.0),
                  ],
                ),
                const SizedBox(height: 25.0),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //页面选择
  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        int itemCount=3;
        if (itemCount == 0) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined, // 使用订单图标
                  color: Colors.brown, // 设置图标颜色为棕色
                  size: 68, // 设置图标大小
                ),
                SizedBox(height: 8), // 添加间距
                Text(
                  "您还没有相关的订单", // 黑色文本
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    //fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4), // 添加间距
                Text(
                  "可以去看看有哪些想买的", // 灰色文本
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        } else {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: itemCount, // 商品卡片数量
            itemBuilder: (context, index) {
              if (index == 0) {
                // 第一张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Review01.jpg",
                  name: "全价冻干幼猫粮",
                  description: "六种鲜肉冻干猫粮1.5kg",
                  tag1: "特约农场",
                  tag2: "假一赔四",
                  tag3: "严谨生产",
                  price: "9.9",
                  quantity: "10",
                  shopName: "猫猫的口袋旗舰店",
                );
              } else if (index == 1) {
                // 第二张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Commodity04.jpg",
                  name: "伟嘉全价成猫猫粮",
                  description: "伟嘉全价成猫猫粮海洋鱼味10kg",
                  tag1: "破损包退",
                  tag2: "假一赔四",
                  tag3: "极速退款",
                  price: "19.9",
                  quantity: "2",
                  shopName: "伟嘉猫粮官方旗舰店",
                );
              } else if (index == 2) {
                // 第三张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Commodity01.jpg",
                  name: "万果季冻干双拼猫粮",
                  description: "冻干猫粮10斤5kg幼猫食大包装",
                  tag1: "高品质",
                  tag2: "营养增肥",
                  tag3: "极速退款",
                  price: "39.9",
                  quantity: "1",
                  shopName: "皇家宠物食品旗舰店",
                );
              }
            },
          );
        }
      case 1:
        int itemCount=0;
        if (itemCount == 0) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined, // 使用订单图标
                  color: Colors.brown, // 设置图标颜色为棕色
                  size: 68, // 设置图标大小
                ),
                SizedBox(height: 8), // 添加间距
                Text(
                  "您还没有相关的订单", // 黑色文本
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    //fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4), // 添加间距
                Text(
                  "可以去看看有哪些想买的", // 灰色文本
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        } else {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: itemCount, // 商品卡片数量
            itemBuilder: (context, index) {
              return null;
            },
          );
        }
      case 2:
        int itemCount=1;
        if (itemCount == 0) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined, // 使用订单图标
                  color: Colors.brown, // 设置图标颜色为棕色
                  size: 68, // 设置图标大小
                ),
                SizedBox(height: 8), // 添加间距
                Text(
                  "您还没有相关的订单", // 黑色文本
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    //fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4), // 添加间距
                Text(
                  "可以去看看有哪些想买的", // 灰色文本
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        } else {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: itemCount, // 商品卡片数量
            itemBuilder: (context, index) {
              if (index == 0) {
                // 第一张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Review01.jpg",
                  name: "全价冻干幼猫粮",
                  description: "六种鲜肉冻干猫粮1.5kg",
                  tag1: "特约农场",
                  tag2: "假一赔四",
                  tag3: "严谨生产",
                  price: "9.9",
                  quantity: "10",
                  shopName: "猫猫的口袋旗舰店",
                );
              }
            },
          );
        }
      case 3:
        int itemCount=2;
        if (itemCount == 0) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined, // 使用订单图标
                  color: Colors.brown, // 设置图标颜色为棕色
                  size: 68, // 设置图标大小
                ),
                SizedBox(height: 8), // 添加间距
                Text(
                  "您还没有相关的订单", // 黑色文本
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    //fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4), // 添加间距
                Text(
                  "可以去看看有哪些想买的", // 灰色文本
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        } else {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: itemCount, // 商品卡片数量
            itemBuilder: (context, index) {
              if (index == 0) {
                // 第一张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Commodity01.jpg",
                  name: "万果季冻干双拼猫粮",
                  description: "冻干猫粮10斤5kg幼猫食大包装",
                  tag1: "高品质",
                  tag2: "营养增肥",
                  tag3: "极速退款",
                  price: "39.9",
                  quantity: "1",
                  shopName: "皇家宠物食品旗舰店",
                );
              } else if (index == 1) {
                // 第二张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Commodity04.jpg",
                  name: "伟嘉全价成猫猫粮",
                  description: "伟嘉全价成猫猫粮海洋鱼味10kg",
                  tag1: "破损包退",
                  tag2: "假一赔四",
                  tag3: "极速退款",
                  price: "19.9",
                  quantity: "2",
                  shopName: "伟嘉猫粮官方旗舰店",
                );
              }
            },
          );
        }
      case 4:
        int itemCount=0;
        if (itemCount == 0) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined, // 使用订单图标
                  color: Colors.brown, // 设置图标颜色为棕色
                  size: 68, // 设置图标大小
                ),
                SizedBox(height: 8), // 添加间距
                Text(
                  "您还没有相关的订单", // 黑色文本
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    //fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4), // 添加间距
                Text(
                  "可以去看看有哪些想买的", // 灰色文本
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        } else {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: itemCount, // 商品卡片数量
            itemBuilder: (context, index) {
              return null;
            },
          );
        }
      case 5:
        int itemCount=3;
        if (itemCount == 0) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined, // 使用订单图标
                  color: Colors.brown, // 设置图标颜色为棕色
                  size: 68, // 设置图标大小
                ),
                SizedBox(height: 8), // 添加间距
                Text(
                  "您还没有相关的订单", // 黑色文本
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    //fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4), // 添加间距
                Text(
                  "可以去看看有哪些想买的", // 灰色文本
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        } else {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: itemCount, // 商品卡片数量
            itemBuilder: (context, index) {
              if (index == 0) {
                // 第一张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Review01.jpg",
                  name: "全价冻干幼猫粮",
                  description: "六种鲜肉冻干猫粮1.5kg",
                  tag1: "特约农场",
                  tag2: "假一赔四",
                  tag3: "严谨生产",
                  price: "9.9",
                  quantity: "10",
                  shopName: "猫猫的口袋旗舰店",
                );
              } else if (index == 1) {
                // 第二张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Commodity04.jpg",
                  name: "伟嘉全价成猫猫粮",
                  description: "伟嘉全价成猫猫粮海洋鱼味10kg",
                  tag1: "破损包退",
                  tag2: "假一赔四",
                  tag3: "极速退款",
                  price: "19.9",
                  quantity: "2",
                  shopName: "伟嘉猫粮官方旗舰店",
                );
              } else if (index == 2) {
                // 第三张卡片
                return ProductCard(
                  isSelected: false,
                  // 商品是否被选中
                  onSelected: () {
                    // 处理商品圆圈点击事件
                  },
                  onShopNameTap: () {
                    // 处理店名点击事件
                  },
                  onArrowTap: () {
                    // 处理箭头点击事件
                  },
                  onCouponTap: () {
                    // 处理领券点击事件
                  },
                  onShareTap: () {
                    // 处理分享点击事件
                  },
                  onProductDetailTap: () {
                    // 处理商品详情点击事件
                  },
                  onPriceFluctuationTap: () {
                    // 处理价格波动点击事件
                  },
                  image: "images/3X/Commodity01.jpg",
                  name: "万果季冻干双拼猫粮",
                  description: "冻干猫粮10斤5kg幼猫食大包装",
                  tag1: "高品质",
                  tag2: "营养增肥",
                  tag3: "极速退款",
                  price: "39.9",
                  quantity: "1",
                  shopName: "皇家宠物食品旗舰店",
                );
              }
            },
          );
        }
      default:
        return const SizedBox(); // 默认情况下返回一个空的SizedBox
    }
  }

  //分类选择按钮
  Widget _buildButton(int index, String text) {
    bool isSelected = index == _selectedIndex;
    return GestureDetector(
      onTap: () {
        _onButtonPressed(index);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        margin: const EdgeInsets.symmetric(horizontal: 4.0), // 添加间距
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.black87, // 字体颜色始终为黑色
            fontSize: isSelected ? 18.0 : 16.0, // 根据选中状态设置字体大小
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
  //推荐笔记卡片
  Widget _buildClickableCardWithImageAndText({required String imageUrl, required String title,
  }) {
    return GestureDetector(
      onTap: () {
        // 在这里添加点击后触发的功能
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 图片部分，占用卡片的3/4高度
            Container(
              height: MediaQuery.of(context).size.width / 2 * 0.75, // 图片占比3/4
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15.0),
                  topRight: Radius.circular(15.0),
                  bottomLeft: Radius.circular(15.0), // 添加底部左右圆角
                  bottomRight: Radius.circular(15.0), // 添加底部左右圆角
                ),
                image: DecorationImage(
                  image: AssetImage(imageUrl), // 替换为你的图片路径
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15.0), // 增加文本与图片的距离
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 15.0), // 增加文本与卡片底部的距离
          ],
        ),
      ),
    );
  }
}

//订单详情卡片
class ProductCard extends StatefulWidget {
  final bool isSelected; // 用于判断商品是否被选中
  final VoidCallback onSelected; // 选择按钮的回调
  final VoidCallback onShopNameTap; // 店名点击回调
  final VoidCallback onArrowTap; // 箭头点击回调
  final VoidCallback onCouponTap; // 领券点击回调
  final VoidCallback onShareTap; // 分享点击回调
  final VoidCallback onProductDetailTap; // 商品详情点击回调
  final VoidCallback onPriceFluctuationTap; // 价格波动点击回调
  final String image; //图片地址
  final String name;  //商品价格
  final String description;  //商品简介
  final String tag1;  //标签1
  final String tag2;  //标签2
  final String tag3;  //标签3
  final String price;  //商品价格
  final String quantity;  //商品数量
  final String shopName;  //店铺名

  const ProductCard({super.key,
    required this.isSelected,
    required this.onSelected,
    required this.onShopNameTap,
    required this.onArrowTap,
    required this.onCouponTap,
    required this.onShareTap,
    required this.onProductDetailTap,
    required this.onPriceFluctuationTap,
    required this.image,
    required this.name,
    required this.description,
    required this.tag1,
    required this.tag2,
    required this.tag3,
    required this.price,
    required this.quantity,
    required this.shopName,
  });

  @override
  _ProductCardState createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late bool isSelected;

  @override
  void initState() {
    isSelected = widget.isSelected;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromRGBO(248, 234, 229, 1.0),
          borderRadius: BorderRadius.circular(20), // 保持圆角边框
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 第一行
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8.0, vertical: 8.0),
              child: Row(
                children: [
                  // 店名文本
                  GestureDetector(
                    onTap: widget.onShopNameTap,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 2.0),
                      child: Text(
                        widget.shopName,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),
                  // 箭头按钮
                  GestureDetector(
                    onTap: widget.onArrowTap,
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                      size: 14,
                    ),
                  ),
                  const Spacer(),
                  // 领券按钮
                  GestureDetector(
                    onTap: widget.onCouponTap,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        '领券',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  // 分享按钮
                  GestureDetector(
                    onTap: widget.onShareTap,
                    child: const Icon(
                      Icons.share,
                      color: Colors.grey,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
              ),
            ),
            // 商品详情卡片
            GestureDetector(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8.0, vertical: 4),
                child: Row(
                  children: [
                    // 商品图片
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        widget.image,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // 商品信息
                    Expanded(
                      child: Padding(
                        //padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 8.0),
                        // 调整上间距
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              // 如果需要，这可以让Row尽可能小
                              children: <Widget>[
                                Text(
                                  widget.name,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                ),
                                const Spacer(),
                                const Text(
                                  '×',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                  ),
                                ),
                                Text(
                                  widget.quantity,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              // 根据需要调整
                              mainAxisAlignment: MainAxisAlignment.start,
                              // 子元素从Row的开始位置对齐
                              children: [
                                Text(
                                  widget.description,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 2.0),
                                const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.grey,
                                  size: 18,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            // 标签
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2, vertical: 0),
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.red),
                                    color: Colors.white,
                                  ),
                                  child: Text(
                                    widget.tag1,
                                    style: const TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2, vertical: 0),
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.red),
                                    color: Colors.white,
                                  ),
                                  child: Text(
                                    widget.tag2,
                                    style: const TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2, vertical: 0),
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.red),
                                    color: Colors.white,
                                  ),
                                  child: Text(
                                    widget.tag3,
                                    style: const TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // 价格
                            Row(
                              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  '¥',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  widget.price,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 26,
                                  ),
                                ),
                                const Spacer(),
                                // 价格波动按钮
                                GestureDetector(
                                  onTap: widget.onPriceFluctuationTap,
                                  child: const Row(
                                    children: [
                                      Text(
                                        '价格波动',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios,
                                        color: Colors.grey,
                                        size: 12,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
