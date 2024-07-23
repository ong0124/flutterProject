import 'package:flutter/material.dart';

import '../../home_page/homepage.dart';
import '../../payment/paymentSucess.dart';
import '../BottomNavigationWidget.dart';

class ShoppingCartScreen extends StatefulWidget {
  @override
  _ShoppingCartScreenState createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  int _currentIndex = 0;
  bool _selectAll = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(234, 209, 201, 1.0),
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
        ),
        backgroundColor: const Color.fromRGBO(234, 209, 201, 1.0),
        title: Row(
          children: [
            const Text(
              '购物车',
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 24.0), // 黑色加粗字体，可调整大小
            ),
            const Text(
              '(3)', // 商品数量
              style: TextStyle(fontSize: 18.0), // 可调整大小
            ),
            const Spacer(), // 将后面的元素推到最右边
            const SizedBox(width: 8.0), // 间距调整
            GestureDetector(
              onTap: () {
                // 处理“管理”点击事件
              },
              child: const Text(
                '管理',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 1, // 商品卡片数量，这里以3为例
              itemBuilder: (context, index) {
                return ProductCard(
                  isSelected: false, // 商品是否被选中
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
                );
              },
            ),
          ),
          Container(
            color: Colors.white, // 底部操作栏背景色
            child: Row(
              children: [
                const SizedBox(width: 8.0), // 间距调整
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectAll = !_selectAll; // 切换全选状态
                      // 处理全选按钮点击事件
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 8.0, 4.0, 8.0),
                    child: ClipOval( // 使用ClipOval来裁剪成圆形
                      child: Container(
                        width: 28.0, // 设置宽度和高度以形成圆形
                        height: 28.0,
                        decoration: BoxDecoration(
                          color: _selectAll ? Colors.orange : Colors.white, // 根据_selectAll的值设置背景色
                          border: Border.all(color: _selectAll ? Colors.orange : Colors.grey, width: 2.0), // 设置边框颜色和宽度
                          shape: BoxShape.circle, // 确保形状为圆形
                        ),
                        child: Center( // 使用Center来居中放置图标
                          child: _selectAll
                              ? const Icon(
                            Icons.check,
                            color: Colors.white, // 勾选图标颜色
                            size: 24.0, // 设置图标大小
                          )
                              : null, // 未选中时不显示图标
                        ),
                      ),
                    ),
                  ),
                ),
                const Text(
                  '全选',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 17.0,
                  ),
                ),
                const Spacer(),
                const Text(
                  '合计: ',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18.0, // 调整“合计：”文本的大小
                  ),
                ),
                const Text(
                  '¥',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 18.0, // 调整价格文本的大小
                  ),
                ),
                const Text(
                  '0',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 30.0, // 调整价格文本的大小
                  ),
                ),
                const SizedBox(width: 8.0), // 间距调整
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PaymentSuccessPage()),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(6.0, 8.0, 15.0, 10.0),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    alignment: Alignment.center,
                    // 设置Container内容的对齐方式为居中
                    child: const Text(
                      '结算',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22.0, // 调整“结算”文本的大小
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      //底部导航按钮
      bottomNavigationBar: BottomNavigationWidget(),
    );
  }
}
//自定义逻辑，截断文本
class TruncateTextByCharCount extends StatelessWidget {
  final String text;
  final int maxCharCount;
  final TextStyle style;
  final VoidCallback? onTap;

  const TruncateTextByCharCount({super.key,
    required this.text,
    required this.maxCharCount,
    this.style = const TextStyle(),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 截断文本到最大字符数，并添加省略号
    String truncatedText = text.length > maxCharCount
        ? '${text.substring(0, maxCharCount)}...'
        : text;

    return GestureDetector(
      onTap: onTap,
      child: Text(
        truncatedText,
        style: style,
        overflow: TextOverflow.ellipsis, // 确保溢出时显示省略号
      ),
    );
  }
}
//自定义商品卡片
class ProductCard extends StatefulWidget {
  final bool isSelected; // 用于判断商品是否被选中
  final VoidCallback onSelected; // 选择按钮的回调
  final VoidCallback onShopNameTap; // 店名点击回调
  final VoidCallback onArrowTap; // 箭头点击回调
  final VoidCallback onCouponTap; // 领券点击回调
  final VoidCallback onShareTap; // 分享点击回调
  final VoidCallback onProductDetailTap; // 商品详情点击回调
  final VoidCallback onPriceFluctuationTap; // 价格波动点击回调

  const ProductCard({super.key,
    required this.isSelected,
    required this.onSelected,
    required this.onShopNameTap,
    required this.onArrowTap,
    required this.onCouponTap,
    required this.onShareTap,
    required this.onProductDetailTap,
    required this.onPriceFluctuationTap,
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
                  // 选择按钮
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isSelected = !isSelected; // 切换选择状态
                        // 处理全选按钮点击事件
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8.0, 8.0, 4.0, 8.0),
                      child: ClipOval( // 使用ClipOval来裁剪成圆形
                        child: Container(
                          width: 25.0, // 设置宽度和高度以形成圆形
                          height: 25.0,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.orange : Colors.white,
                            // 根据_selectAll的值设置背景色
                            border: Border.all(
                                color: isSelected ? Colors.orange : Colors.grey,
                                width: 2.0),
                            // 设置边框颜色和宽度
                            shape: BoxShape.circle, // 确保形状为圆形
                          ),
                          child: Center( // 使用Center来居中放置图标
                            child: isSelected
                                ? const Icon(
                              Icons.check,
                              color: Colors.white, // 勾选图标颜色
                              size: 21.0, // 设置图标大小
                            )
                                : null, // 未选中时不显示图标
                          ),
                        ),
                      ),
                    ),
                  ),
                  // 店名文本
                  GestureDetector(
                    onTap: widget.onShopNameTap,
                    child: const Padding(
                      padding: EdgeInsets.only(left: 8.0, right: 2.0),
                      child: Text(
                        '猫猫的口袋旗舰店',
                        style: TextStyle(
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
                    child: Icon(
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
              onTap: widget.onProductDetailTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8.0, vertical: 4),
                child: Row(
                  children: [
                    // 选择按钮
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isSelected = !isSelected; // 切换选择状态
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ClipOval(
                          child: Container(
                            width: 25.0,
                            height: 25.0,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.orange : Colors.white,
                              border: Border.all(
                                color: isSelected ? Colors.orange : Colors.grey,
                                width: 2.0,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: isSelected
                                  ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 21.0,
                              )
                                  : null,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // 商品图片
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'images/2X/Review01.jpg',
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

                            const Row(
                              mainAxisSize: MainAxisSize.min,
                              // 如果需要，这可以让Row尽可能小
                              children: <Widget>[
                                Text(
                                  '全价冻干幼猫粮',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  '×3',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Row(
                              mainAxisSize: MainAxisSize.min,
                              // 根据需要调整
                              mainAxisAlignment: MainAxisAlignment.start,
                              // 子元素从Row的开始位置对齐
                              children: [
                                Text(
                                  '六种鲜肉冻干猫粮1.5kg',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(width: 2.0),
                                Icon(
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
                                  child: const Text(
                                    '破损包退',
                                    style: TextStyle(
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
                                  child: const Text(
                                    '假一赔四',
                                    style: TextStyle(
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
                                  child: const Text(
                                    '极速退款',
                                    style: TextStyle(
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
                                const Text(
                                  '9.9',
                                  style: TextStyle(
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

