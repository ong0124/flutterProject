import 'package:flutter/material.dart';

List<String> guanzhu = [
  '宠物乐园', '狗狗世界', '猫咪之家', '萌宠坊', '宠物天堂', '小动物乐园', '可爱宠物店',
];
List<String> guanzhuphoto = [
  'images/3X/dian1.jpg', 'images/3X/dian2.jpg', 'images/3X/dian3.jpg', 'images/3X/dian4.jpg', 'images/3X/dian5.jpg', 'images/3X/dian6.jpg', 'images/3X/dian7.jpg',
];
List<String> changuan = [
  '宠物之家', '宠物乐园', '萌宠之家', '爱宠商店', '宠物伴侣', '宠物天地', '乐宠之家',
];
List<String> maiguo = [
  '宠物乐园', '宠物之家', '宠物乐园', '萌宠坊', '宠物小屋', '宠物乐园'
];


class FollowedPage extends StatefulWidget {
  @override
  _FollowedPageState createState() => _FollowedPageState();
}

class _FollowedPageState extends State<FollowedPage> {
  int _selectedTheme = 0; // Variable to track the selected theme

  void _selectTheme(int theme) {
    setState(() {
      _selectedTheme = theme;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(234, 209, 201, 1.0),
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(234, 209, 201, 1.0),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // 返回上一页
          },
        ),
        title: Text('关注店铺'),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              3,
                  (index) {
                List<String> buttonTexts = [
                  "关注",
                  "常逛",
                  "买过",
                ];
                return _buildButton(index, buttonTexts[index]);
              },
            ),
          ),
          Expanded(
            child: Center(
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedTheme) {
      case 0:
        return ListView.builder(
          itemCount: guanzhu.length, // 商品卡片数量，这里以3为例
          itemBuilder: (context, index) {
            return _buildImageList(0,guanzhu[index],index);
          },
        );
      case 1:
        return ListView.builder(
          itemCount: changuan.length, // 商品卡片数量，这里以3为例
          itemBuilder: (context, index) {
            return _buildImageList(1,changuan[index],index);
          },
        );
      case 2:
        return ListView.builder(
          itemCount: maiguo.length, // 商品卡片数量，这里以3为例
          itemBuilder: (context, index) {
            return _buildImageList(1,maiguo[index],index);
          },
        );

      default:
        return Text('Select a theme');
    }
  }
  //分类选择按钮
  Widget _buildButton(int index, String text) {
    bool isSelected = index == _selectedTheme;
    return GestureDetector(
      onTap: () {
        _selectTheme(index);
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
}
Widget _buildImageList(int index, String name,int i) {//构建评论列表项
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            width: 60, // Set a smaller width for the circular avatar
            height: 60, // Set a smaller height for the circular avatar
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(guanzhuphoto[i]), // Use the 'Home01.png' image
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(width: 10), // Add some spacing between the avatar and text
          Text(
            name,
            style: TextStyle(
              color: Colors.black,
              fontSize: 25,
            ),
          ),
          Spacer(), // Add a spacer to push the following widget to the right
          Container( // Wrap the if statement with a Container widget
            child: index != 0 ? Container(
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
            ) : Container(), // Return an empty container when the condition is not met
          ),
        ],
      ),
      SizedBox(height: 10),
      Container(
        height: 1,
        width: 500,
        color: Colors.grey, // Change the color to grey for the divider
      ),
      SizedBox(height: 10),


    ],
  );
}
