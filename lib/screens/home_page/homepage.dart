import 'package:app/screens/home_page/ityinfFont.dart';
import 'package:app/shared/resources/colors.dart';
import 'package:flutter/material.dart';
import '../../TrainingNew/training(NEW).dart';
import '../../layout/Clickable4CardWidget.dart';
import '../../top/SearchBar.dart';
import '../HospitalPage/hospitalPage1.dart';
import '../TryCare_page/TryCare.dart';
import '../beautyPage/beautyPage.dart';
import '../boarding_page/boardingpage.dart';
import '../bottom/BottomNavigationWidget.dart';
import '../mall/shopMall.dart';
import 'myPetProfile.dart';
import 'petDaily.dart';
import 'homepagedata.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  int _currentIndex = 0; // 用于跟踪当前选中的底部导航项
  bool _isFollowSelected = false;
  bool _isRecommendSelected = true;
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0; // 跟踪当前页码

  // 在 initState 方法中监听页面变化
  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  // 请确保在 dispose 方法中释放资源
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(4),
          color: AppColors.second,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SizedBox(height: 20.0),
              Container(
                padding: const EdgeInsets.fromLTRB(0.0, 18.0, 16.0, 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      ItyingFont.landmark,
                      size: 25.0,
                    ),
                    Text('华侨大学(厦门校区)'),
                    Spacer(),
                    Icon(
                      ItyingFont.scan,
                      size: 32.0,
                    ),
                  ],
                ),
              ),
//地标
              CustomSearchBar(),
//搜索框
              Container(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      ItyingFont.horn,
                      color: AppColors.forth,
                      size: 24.0,
                    ),
                    SizedBox(width: 8.0),
                    Expanded(
                      child: Text(
                        '宠宝是一款基于Android Studio平台制作的宠物服务app，专为宠物爱好者打造。提供试养、寄养、美容等服务，用户可通过简单的点击按钮和滑动操作来使用相应功能。引入试养、第三方服务等模块，为用户提供更多选择和贴心体验。',
                        style: TextStyle(fontSize: 16.0),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
//喇叭通知今日热点
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(248, 234, 229, 1.0),
                    borderRadius: BorderRadius.circular(18.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 4,
                    crossAxisSpacing: 12.0,
                    mainAxisSpacing: 12.0,
                    children: [
                      _buildLandmarkSymbol(
                        ItyingFont.pet,
                        '试养',
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Trypage()),
                          );
                        },
                      ),
                      _buildLandmarkSymbol(
                        ItyingFont.jisu,
                        '寄宿',
                            () {
                          Navigator.push(
                            context,
                            // 下面这行修改为跳到寄宿页面
                            MaterialPageRoute(builder: (context) => ShopHomePage(key: GlobalKey())),
                          );
                        },
                      ),
                      _buildLandmarkSymbol(
                        ItyingFont.meirong,
                        '美容',
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => beautyPage(key: GlobalKey())),
                          );
                        },
                      ),
                      _buildLandmarkSymbol(
                        ItyingFont.yiyuan,
                        '医院',
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => HospitalNewPage(key: GlobalKey())),
                          );
                        },
                      ),
                      _buildLandmarkSymbol(
                        ItyingFont.shnagcheng,
                        '商城',
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MallPage()),
                          );
                        },
                      ),
                      _buildLandmarkSymbol(
                        ItyingFont.xunlian,
                        '训练',
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => TrainPage()),
                          );
                        },
                      ),
                      _buildLandmarkSymbol(
                        Icons.pets,
                        '宠物日志',
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => PetDaily()),
                          );
                        },
                      ),
                      _buildLandmarkSymbol(
                        ItyingFont.qita,
                        '我的宠物',
                            () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => PetDetails()),
                              );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 0.0),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: _pageController,
                        itemCount: merchant[0].homeImage.length,
                        itemBuilder: (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage(merchant[0].homeImage[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 10.0,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildDot(0),
                            _buildDot(1),
                            _buildDot(2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Clickable4CardWidget(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(),
    );
  }


  Widget _buildLandmarkSymbol(IconData icon, String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColors.forth,
            size: 50.0,
          ),
          SizedBox(height: 5.0),
          Text(text),
        ],
      ),
    );
  }//自建组件

  // 自定义方法，用于构建指示点
  Widget _buildDot(int index) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: _currentPage == index ? 10.0 : 8.0, // 当前页的指示点更大
        height: 8.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _currentPage == index ? Colors.black : Colors.orange,
        ),
      ),
    );
  }


}