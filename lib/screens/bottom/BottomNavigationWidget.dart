import 'package:app/screens/bottom/shoppingCart/ShoppingCartPage.dart';
import 'package:flutter/material.dart';
import '../../shared/resources/colors.dart';
import '../home_page/homepage.dart';
import 'Massage/massage.dart';
import 'Personal/personalPage.dart';
import 'PostNVideo/video.dart';

class BottomNavigationWidget extends StatefulWidget {
  @override
  _BottomNavigationWidgetState createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.third,
      selectedItemColor: Colors.white,
      unselectedItemColor: AppColors.white,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      onTap: (index) {
        if ( index ==0 || index != _currentIndex ) { // 如果点击的按钮不是当前页面所对应的按钮
          setState(() {
            _currentIndex = index;
          });
          final page = _navigateToPage(index);
          if (page != null ) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          }
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: '首页',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.explore),
          label: '发现',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.message),
          label: '消息',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: '购物车',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: '我的',
        ),
      ],
    );
  }

  Widget? _navigateToPage(int index) {
    switch (index) {
      case 0:
        return HomePage();
      case 2:
        return ChatsRoomsPage();
      case 1:
        return VideoPage();
      case 3:
        return ShoppingCartScreen();
      case 4:
        return PersonalHomePage();
      default:
        return null;
    }
  }
}