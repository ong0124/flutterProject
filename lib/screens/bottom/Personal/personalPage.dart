import 'package:flutter/material.dart';
import 'CustomDrawer.dart';
import '../../home_page/customerService/customerService2.dart';
import '../../home_page/ityinfFont.dart';
import 'ItemTrack.dart';
import 'zuji.dart';
import 'followedShop.dart';
import 'topUP.dart';
import 'savedPage.dart';
import '../BottomNavigationWidget.dart';

class PersonalHomePage extends StatefulWidget {
  @override
  _PersonalHomePageState createState() => _PersonalHomePageState();
}
class _PersonalHomePageState extends State<PersonalHomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color.fromRGBO(234, 209, 201, 1.0),
      body: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Card(
              child:Container(
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(
                      234, 209, 201, 1.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: ListTile(
                  title: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 80, // 设置更小的宽度
                        height: 80, // 设置更小的高度
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('images/profile.png'), // 使用第一张图片
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text('用户名'),
                              Text('账号'),
                              Text('关注1 | 粉丝0 | 好友 0'),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildLandmarkSymbol(ItyingFont.kefu,'客服 '),

                            _buildLandmarkSymbol(ItyingFont.shezhi,'设置'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ) ,
            ),
          ),
          SizedBox(height: 25),
          Padding(
            padding: EdgeInsets.all(10.0),
            child: Row(
              children: [
                _buildLandmarkSymbol1(ItyingFont.shouchan, '收藏  '),
                SizedBox(width: 50), // 添加间距
                _buildLandmarkSymbol1(ItyingFont.guanzhudianpu, '关注店铺'),
                SizedBox(width: 50), // 添加间距
                _buildLandmarkSymbol1(ItyingFont.zuji, '足迹'),
                SizedBox(width: 50), // 添加间距
                _buildLandmarkSymbol1(ItyingFont.lingqianbao, '零钱 '),
              ],
            ),
          ),
          SizedBox(height: 25),
          Container(
            height: 120.0,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(234, 209, 201, 1.0),
              borderRadius: BorderRadius.circular(18.0),
              border: Border.all(
                color: Colors.grey.withOpacity(0.5),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  _buildLandmarkSymbol1(Icons.monetization_on_outlined, '待付款'),
                  SizedBox(width: 25), // Add spacing
                  _buildLandmarkSymbol1(ItyingFont.daifahuo, '待发货'),
                  SizedBox(width: 25), // Add spacing
                  _buildLandmarkSymbol1(ItyingFont.daishouhuo, '待收货'),
                  SizedBox(width: 25), // Add spacing
                  _buildLandmarkSymbol1(ItyingFont.daipingjia, '待评价'),
                  SizedBox(width: 25), // Add spacing
                  _buildLandmarkSymbol1(ItyingFont.tuikuan, '退款/售后'),
                ],
              ),
            ),
          )

        ],
      ),
      endDrawer: CustomDrawer(),
      bottomNavigationBar: BottomNavigationWidget(),
    );
  }
  Widget _buildLandmarkSymbol(IconData icon, String text) {
    return InkWell(
      onTap: () {
        if (text == '设置') {
          _scaffoldKey.currentState!.openEndDrawer();
        } else if (text == '客服 ') {
          // 导航到客服屏幕
          Navigator.push(context, MaterialPageRoute(builder: (context) => customerService()));
        }
      },
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.black,
            size: 25.0,
          ),
          SizedBox(height: 5.0),
          Text(text),
        ],
      ),
    );
  }//自建组件
  Widget _buildLandmarkSymbol1(IconData icon, String text) {
    return InkWell(
      onTap: () {
        switch (text) {
          case '收藏  ':
            Navigator.push(context, MaterialPageRoute(builder: (context) => SavedPage()));
            break;
          case '关注店铺':
            Navigator.push(context, MaterialPageRoute(builder: (context) => FollowedPage()));
            break;
          case '足迹':
            Navigator.push(context, MaterialPageRoute(builder: (context) => zujiPage()));
            break;
          case '零钱 ':
            Navigator.push(context, MaterialPageRoute(builder: (context) => TopUpPage()));
            break;
          case '待发货':
          case '待收货':
          case '待评价':
          case '退款/售后':
          case '待付款':
            Navigator.push(context, MaterialPageRoute(builder: (context) => ItemTrackPage()));
            break;
          default:
            break;
        }
      },
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.brown,
            size: 50.0,
          ),
          SizedBox(height: 5.0),
          Text(text),
        ],
      ),
    );
  }//自建组件
}
