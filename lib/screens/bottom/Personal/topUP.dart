import 'package:app/screens/bottom/Personal/paymentList.dart';
import 'package:flutter/material.dart';

class TopUpPage extends StatefulWidget {
  const TopUpPage({super.key});

  @override
  _TopUpPage createState() => _TopUpPage();
}

class _TopUpPage extends State<TopUpPage> {
  int _selectedButtonIndex = 0; // 充值金额选择，初始默认选中第一个按钮

  void _onButtonPressed(int index) {
    setState(() {
      _selectedButtonIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(239, 239, 239, 1.0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Center(
          child: Text(
            '    我的零钱',
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => paymentList()));
            },
            child: const Text(
              '账单',
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      backgroundColor: const Color.fromRGBO(239, 239, 239, 1.0),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(250, 94, 47, 1.0),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  '零钱余额（元）',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  '0.00',
                  style: TextStyle(color: Colors.white, fontSize: 60),
                  textAlign: TextAlign.center,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center, // 使Row中的子项居中
                  children: [
                    TextButton(
                      onPressed: () {
                        //详细规则功能
                      },
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        // 让Row尽可能小
                        mainAxisAlignment: MainAxisAlignment.center,
                        // 使Row中的子项居中
                        children: [
                          Text(
                            '邮费、话费充值等无法使用零钱支付   详细规则',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                          Icon(Icons.arrow_forward_ios, color: Colors.white,
                              size: 14),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.fromLTRB(6.0, 3.0, 5.0, 5.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // 子元素之间会平均分配空间
                  children: <Widget>[
                    const Text(
                      '   充值',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // 提现按钮的点击事件
                      },
                      child: const Text(
                        '提现',
                        style: TextStyle(color: Colors.black, fontSize: 17),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildButton(0, '充10元'),
                        const SizedBox(height: 10),
                        _buildButton(4, '充50元'),
                      ],
                    ),
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildButton(1, '充20元'),
                        const SizedBox(height: 10),
                        _buildButton(5, '充100元'),
                      ],
                    ),
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildButton(2, '充30元'),
                        const SizedBox(height: 10),
                        _buildButton(6, '充200元'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 300.0,
                  child: ElevatedButton(
                    onPressed: () {
                      // 按钮点击事件
                    },
                    style: ElevatedButton.styleFrom(
                      primary: const Color.fromRGBO(252, 124, 85, 1.0),
                      padding: const EdgeInsets.all(1.0), // 调整内边距
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min, // 让Column的高度自适应其内容
                      children: <Widget>[
                        Text(
                          '找人充',
                          style: TextStyle(fontSize: 17.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '并同意零钱服务协议',
                          style: TextStyle(fontSize: 13.0, color: Colors
                              .white), // 调整字体大小以适应按钮高度
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    // 按钮点击事件
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    // 设置背景颜色为白色
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                      side: const BorderSide(
                          color: Color.fromRGBO(252, 113, 71, 1.0),
                          width: 1.0), // 设置边缘线颜色和宽度
                    ),
                    primary: const Color.fromRGBO(252, 113, 71, 1.0),
                    // 设置文本颜色为橙色
                    padding: const EdgeInsets.symmetric(
                        vertical: 1.0, horizontal: 16.0), // 调整按钮内边距来影响文本位置
                  ),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min, // 让Column高度自适应其内容
                    crossAxisAlignment: CrossAxisAlignment.center, // 水平居中文本
                    children: <Widget>[
                      Text(
                        '去充值',
                        style: TextStyle(fontSize: 17.0,
                            fontWeight: FontWeight.bold,
                            color: Color.fromRGBO(252, 113, 71, 1.0)),
                      ),
                      Text(
                        '并同意零钱服务协议',
                        style: TextStyle(fontSize: 13.0,
                            color: Color.fromRGBO(
                                252, 113, 71, 1.0)), // 调整字体大小以适应按钮高度
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const Text(
                      '使用充值代表同意',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {
                        // 《零钱服务协议》按钮点击事件
                      },
                      style: ButtonStyle(
                        padding: MaterialStateProperty.all(
                          const EdgeInsets.symmetric(
                              horizontal: 0.0, vertical: 0.0), // 设置水平和垂直内边距
                        ),
                        backgroundColor: MaterialStateProperty.all(
                            Colors.transparent), // 如果需要透明背景色
                        overlayColor: MaterialStateProperty.resolveWith<Color?>(
                              (Set<MaterialState> states) {
                            if (states.contains(MaterialState.pressed)) {
                              return Colors.transparent;
                            }
                            return null; // 不显示按压时的覆盖色
                          },
                        ),
                      ),
                      child: const Text(
                        '《零钱服务协议》',
                        style: TextStyle(color: Colors.orange,
                            fontSize: 14,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // 《个人信息处理规则》按钮点击事件
                      },
                      style: ButtonStyle(
                        padding: MaterialStateProperty.all(
                          const EdgeInsets.symmetric(
                              horizontal: 0.0, vertical: 0.0), // 设置水平和垂直内边距
                        ),
                        backgroundColor: MaterialStateProperty.all(
                            Colors.transparent), // 如果需要透明背景色
                        overlayColor: MaterialStateProperty.resolveWith<Color?>(
                              (Set<MaterialState> states) {
                            if (states.contains(MaterialState.pressed)) {
                              return Colors.transparent;
                            }
                            return null; // 不显示按压时的覆盖色
                          },
                        ),
                      ),
                      child: const Text(
                        '《个人信息处理规则》',
                        style: TextStyle(color: Colors.orange,
                            fontSize: 14,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
              ],
            ),
          ),
        ],
      ),
    );
  }
  //充值金额按钮
  Widget _buildButton(int index, String text) {
    double buttonWidth = 110.0; // 设置一个固定的宽度
    bool isSelected = index == _selectedButtonIndex;
    Color buttonColor = isSelected
        ? const Color.fromRGBO(245, 242, 239, 1.0)
        : const Color.fromRGBO(246, 244, 244, 1.0);
    Color textColor = isSelected
        ? const Color.fromRGBO(252, 113, 71, 1.0)
        : Colors.black;
    Color borderColor = isSelected
        ? const Color.fromRGBO(252, 113, 71, 1.0)
        : Colors.transparent;

    return GestureDetector(
      onTap: () {
        _onButtonPressed(index);
      },
      child: Container(
        width: buttonWidth, // 设置按钮宽度
        decoration: BoxDecoration(
          color: buttonColor,
          border: Border.all(color: borderColor, width: 1.0), // 设置边缘线宽度为1.0
          borderRadius: BorderRadius.circular(8.0),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Text(
          text,
          style: TextStyle(
              color: textColor, fontSize: 17, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center, // 显式设置文本水平居中
        ),
      ),
    );
  }
}
