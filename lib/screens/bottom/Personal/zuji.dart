import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class zujiPage extends StatefulWidget {
  const zujiPage({super.key});

  @override
  _zujiPageState createState() => _zujiPageState();
}

class _zujiPageState extends State<zujiPage> {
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
        // 设置标题行背景颜色
        elevation: 0,
        actions: <Widget>[
          const SizedBox(width: 90),
          const Text(
            ' 我的足迹(26)',
            style: TextStyle(color: Colors.black, fontSize: 20,fontWeight: FontWeight.bold,),
          ),
          const SizedBox(width: 26),
          IconButton(
            icon: const Icon(
              Icons.search,
              color: Colors.black,
              size: 30,
            ),
            iconSize: 30,
            onPressed: () {},
          ),
          TextButton(
            onPressed: () {
              //管理功能
            },
            child: const Text(
              '管理',
              style: TextStyle(color: Colors.black, fontSize: 20,fontWeight: FontWeight.bold,),
            ),
          ),
          const SizedBox(width: 5),
        ],
      ),
      backgroundColor: const Color.fromRGBO(245, 225, 220, 1.0),
      body: ListView(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              4,
                  (index) {
                List<String> buttonTexts = [
                  "宝贝",
                  "店铺",
                  "图文",
                  "视频",
                ];
                return _buildButton(index, buttonTexts[index]);
              },
            ),
          ),
          //const SizedBox(height: 8),
          //页面选择
           _buildContent(),
        ],
      ),
    );
  }

  //页面选择
  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0: //宝贝
        int itemCount = 5;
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
                  image: "images/5X/Review01.jpg",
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
                  image: "images/5X/Commodity04.jpg",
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
                  image: "images/5X/Commodity01.jpg",
                  name: "万果季冻干双拼猫粮",
                  description: "冻干猫粮10斤5kg幼猫食大包装",
                  tag1: "高品质",
                  tag2: "营养增肥",
                  tag3: "极速退款",
                  price: "39.9",
                  quantity: "1",
                  shopName: "皇家宠物食品旗舰店",
                );
              } else if (index == 3) {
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
                  image: "images/5X/Commodity05.png",
                  name: "LumaMix 猫咪可爱口水巾",
                  description: "四季轻薄原创",
                  tag1: "柔软舒适",
                  tag2: "吸水性强",
                  tag3: "一巾多用",
                  price: "6.6",
                  quantity: "1",
                  shopName: "宠爱生活馆",
                );
              } else if (index == 4) {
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
                  image: "images/5X/Commodity06.jpg",
                  name: "柴犬柯基狗狗无袖马甲",
                  description: "春夏天背心薄款防掉毛防脏防晒",
                  tag1: "透气舒适",
                  tag2: "保暖防护",
                  tag3: "可爱时尚",
                  price: "50",
                  quantity: "1",
                  shopName: "萌宠乐园坊",
                );
              }
            },
          );
        }
      case 1:
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0), // 圆角
            color: const Color.fromRGBO(245, 225, 220, 1.0),
          ),
          margin: const EdgeInsets.symmetric(vertical: 10.0), // 与页面底部的间距
          child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              petStoreNames.length,
                  (index) => _buildImageList(petStoreNames[index],image[index]),
            ),
          ),
        );
      case 2: //图文
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0), // 圆角
            color: const Color.fromRGBO(245, 225, 220, 1.0),
          ),
          margin: const EdgeInsets.symmetric(vertical: 10.0), // 与页面底部的间距
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 布局两行，每行两个卡片
              Row(
                children: [
                  const SizedBox(width: 20.0),
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/GroomService01.jpg',
                      title: '精心塑造独具匠心的时尚酷酷造型，彰显其独特魅力与个性风采',),
                  ),
                  const SizedBox(width: 16.0), // 卡片之间的间距
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/Service01.jpg',
                      title: '猫咪零食猫条营养增肥小猫罐头幼猫小鱼干',),
                  ),
                  const SizedBox(width: 20.0),
                ],
              ),
              const SizedBox(height: 20.0), // 两行卡片之间的间距
              Row(
                children: [
                  const SizedBox(width: 20.0),
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/GroomService02.jpg',
                      title: '猫咪送去赛洗后也太好看了！',),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/GroomEnvironment04.jpg',
                      title: '这家店的寄宿环境也太顶了，下次还去！',),
                  ),
                  const SizedBox(width: 20.0),
                ],
              ),
              const SizedBox(height: 25.0),
              Row(
                children: [
                  const SizedBox(width: 20.0),
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/Commodity02.jpg',
                      title: '网易天成 全价冻干生骨肉三拼猫粮🐱',),
                  ),
                  const SizedBox(width: 16.0), // 卡片之间的间距
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/HotelService01.jpg',
                      title: '宠物寄养不知道去哪家店？来看这里就知道了',),
                  ),
                  const SizedBox(width: 20.0),
                ],
              ),
              const SizedBox(height: 20.0), // 两行卡片之间的间距
              Row(
                children: [
                  const SizedBox(width: 20.0),
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/Note01.jpg',
                      title: 'WOWO猫粮喔喔猫粮生骨肉幼猫奶糕',),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: _buildClickableCardWithImageAndText(
                      imageUrl: 'images/5X/Commodity03.jpg',
                      title: '皇家royal canin K36幼猫猫粮10kg',),
                  ),
                  const SizedBox(width: 20.0),
                ],
              ),
              const SizedBox(height: 25.0),
            ],
          ),
        );
      case 3: //视频
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0), // 圆角
            color: const Color.fromRGBO(245, 225, 220, 1.0),
          ),
          margin: const EdgeInsets.symmetric(vertical: 10.0), // 与页面底部的间距
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomWidget(
                videoUrl: "images/Videos/videos03.mp4",
                // 视频的链接
                title: "萌宠仓鼠的日常",
                // 视频的标题
                avatarUrl: "images/5X/Headshot02.jpg",
                // 作者的头像
                authorName: "宠博士",
                // 作者的名称
                viewCount: 758,
                // 视频观看次数
                date: DateTime(2024, 9), // 视频发布时间
              ),
              const SizedBox(height: 20.0),
              CustomWidget(
                videoUrl: "images/Videos/videos5.mp4",
                // 视频的链接
                title: "仓鼠生活大揭秘",
                // 视频的标题
                avatarUrl: "images/5X/Headshot03.jpg",
                // 作者的头像
                authorName: "布鲁斯",
                // 作者的名称
                viewCount: 9552,
                // 视频观看次数
                date: DateTime(2023, 11), // 视频发布时间
              ),
              const SizedBox(height: 20.0),
              CustomWidget(
                videoUrl: "images/Videos/videos7.mp4",
                // 视频的链接
                title: "仓鼠萌趣瞬间",
                // 视频的标题
                avatarUrl: "images/5X/Service08.jpg",
                // 作者的头像
                authorName: "柯基福仔",
                // 作者的名称
                viewCount: 2343,
                // 视频观看次数
                date: DateTime(2024, 6), // 视频发布时间
              ),
              const SizedBox(height: 20.0),
              CustomWidget(
                videoUrl: "images/Videos/videos10.mp4",
                // 视频的链接
                title: "狗狗的生活习惯",
                // 视频的标题
                avatarUrl: "images/5X/Headshot01.jpg",
                // 作者的头像
                authorName: "蔡医生",
                // 作者的名称
                viewCount: 319,
                // 视频观看次数
                date: DateTime(2024, 1), // 视频发布时间
              ),
              const SizedBox(height: 20.0),
            ],
          ),
        );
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
            color: isSelected ? Colors.deepOrangeAccent : Colors.black,
            fontSize: isSelected ? 20.0 : 18.0, // 根据选中状态设置字体大小
            fontWeight:FontWeight.bold,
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
//视频组件
class CustomWidget extends StatefulWidget {
  final String videoUrl; // the url of the video
  final String title; // the title or description of the video
  final String avatarUrl; // the url of the author's avatar
  final String authorName; // the name or username of the author
  final int viewCount; // the view count of the video
  final DateTime date; // the date and time of the video

  const CustomWidget({
    super.key,
    required this.videoUrl,
    required this.title,
    required this.avatarUrl,
    required this.authorName,
    required this.viewCount,
    required this.date,
  });

  @override
  _CustomWidgetState createState() => _CustomWidgetState();
}

class _CustomWidgetState extends State<CustomWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    // _controller = VideoPlayerController.network(widget.videoUrl)
    _controller = VideoPlayerController.asset(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            // the video thumbnail
            SizedBox(
              width: 400,
              height: 220,
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            ),

            // the play button
            Positioned.fill(
              child: Center(
                child: IconButton(
                  icon: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    color: Colors.white,
                    size: 48,
                  ),
                  onPressed: () {
                    setState(() {
                      _controller.value.isPlaying
                          ? _controller.pause()
                          : _controller.play();
                    });
                  },
                ),
              ),
            ),
          ],
        ),
        //信息栏
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //作者头像
              CircleAvatar(

                backgroundColor: Colors.grey[200], // 设置背景颜色为灰色

                radius: 30.0, // 设置头像半径为30

                child: Image.asset(

                  widget.avatarUrl, // 假设你更换了图片资源为 'image.jpg'

                  fit: BoxFit.cover, // 图片填充方式为覆盖整个CircleAvatar

                ),

              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(width:7),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const SizedBox(width: 8),
                          // the author name
                          Text(
                            widget.authorName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 16),
                          // the view count
                          Text(
                            '${widget.viewCount}次观看',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              PopupMenuButton(
                icon: const Icon(Icons.more_vert),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'homepage',
                    child: Text('跳转到作者主页'),
                  ),
                  const PopupMenuItem(
                    value: 'share',
                    child: Text('分享视频'),
                  ),
                  const PopupMenuItem(
                    value: 'favorite',
                    child: Text('收藏视频'),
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
    );
  }
}
//店铺
Widget _buildImageList(String name ,String imageUrl) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            width: 50, // Set a smaller width for the circular avatar
            height: 50, // Set a smaller height for the circular avatar
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 10), // Add some spacing between the avatar and text
          Text(
            name,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
            ),
          ),
          const Spacer(), // Add a spacer to push the following widget to the right
          Container(
            margin: const EdgeInsets.fromLTRB(6.0, 8.0, 15.0, 10.0),
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(30.0),
            ),
            alignment: Alignment.center,
            width: 90,
            child: const Text(
              '+关注',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22.0, // 调整“关注”文本的大小
              ),
            ),
          ),
        ],
      ),
      Container(
        height: 1,
        width: 500,
        color: Colors.white,
      ),
    ],
  );
}
//店铺名列表
List<String> petStoreNames = [
  '宠物乐园', '狗狗世界', '猫咪之家', '萌宠坊', '宠物天堂', '小动物乐园', '可爱宠物店',
  '宠物之家', '宠物乐园', '萌宠之家', '爱宠商店', '宠物伴侣', '宠物天地', '乐宠之家',
  '宠物乐园',
];
//店铺图片地址列表
List<String> image = [
  'images/5X/PetGroom01.png', 'images/5X/PetGroom02.jpg', 'images/5X/PetGroom03.jpg',
  'images/5X/PetGroom04.jpg', 'images/5X/PetHotel01.jpg', 'images/5X/PetHotel02.jpg',
  'images/5X/PetHotel03.jpg', 'images/5X/PetHotel04.jpg', 'images/5X/Service01.jpg',
  'images/5X/Service02.jpg', 'images/5X/Service03.jpg', 'images/5X/GroomEnvironment01.jpg',
  'images/5X/GroomEnvironment02.jpg', 'images/5X/HotelService01.jpg', 'images/5X/HotelService03.jpg',
  'images/5X/HotelService03.jpg',
];