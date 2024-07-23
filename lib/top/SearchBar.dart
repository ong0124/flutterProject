import 'package:flutter/material.dart';
import '../shared/resources/colors.dart';

class CustomSearchBar extends StatefulWidget {
  @override
  _CustomSearchBarState createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  List<String> list = [
    "Flutter",
    "React",
    "Ionic",
    "Xamarin",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.forth,
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          SizedBox(width: 8.0), // 添加一个小的水平填充
          Icon(
            Icons.search,
            color: Colors.white, // 更改搜索图标的颜色
          ),
          SizedBox(width: 8.0), // 再次添加一个小的水平填充
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: '搜索',
                hintStyle: TextStyle(color: AppColors.white),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(10.0),
              ),
              onTap: () {
                // 在这里处理点击搜索框的操作
              },
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.clear,
              color: Colors.white, // 更改清除图标的颜色
            ),
            onPressed: () {
              // 在这里处理清除操作
            },
          ),
        ],
      ),
    );
  }
}
