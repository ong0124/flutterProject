import 'package:flutter/material.dart';
import '../screens/home_page/DetailsPost/DetailsPost.dart';
import '../screens/home_page/homepagedata.dart';

class Clickable4CardWidget extends StatefulWidget {
  @override
  _Clickable4CardWidgetState createState() => _Clickable4CardWidgetState();
}

class _Clickable4CardWidgetState extends State<Clickable4CardWidget> {
  bool _isFollowSelected = true;
  bool _isRecommendSelected = false;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10.0, 20.0, 10.0, 30.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          color: const Color.fromRGBO(248, 234, 229, 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10.0),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          _isFollowSelected = true;
                          _isRecommendSelected = false;
                        });
                      },
                      child: Text(
                        '关注',
                        style: TextStyle(
                          fontSize: 22.0,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          decoration: _isFollowSelected
                              ? TextDecoration.underline
                              : TextDecoration.none,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    InkWell(
                      onTap: () {
                        setState(() {
                          _isFollowSelected = false;
                          _isRecommendSelected = true;
                        });
                      },
                      child: Text(
                        '推荐',
                        style: TextStyle(
                          fontSize: 22.0,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          decoration: _isRecommendSelected
                              ? TextDecoration.underline
                              : TextDecoration.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15.0),
            Row(
              children: [
                const SizedBox(width: 20.0),
                Expanded(
                  child: _isFollowSelected
                      ? _buildClickableCardWithImageAndText(
                    merchant[0].concernImage[0],
                    merchant[0].concernText[0],
                    merchant[0].DetailsPhoto[0],
                  )
                      : _buildClickableCardWithImageAndText(
                    merchant[0].recommendImage[0],
                    merchant[0].recommendText[0],
                    merchant[0].DetailsPhoto[4],
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: _isFollowSelected
                      ? _buildClickableCardWithImageAndText(
                    merchant[0].concernImage[1],
                    merchant[0].concernText[1],
                    merchant[0].DetailsPhoto[1],
                  )
                      : _buildClickableCardWithImageAndText(
                    merchant[0].recommendImage[1],
                    merchant[0].recommendText[1],
                    merchant[0].DetailsPhoto[5],
                  ),
                ),
                const SizedBox(width: 20.0),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              children: [
                const SizedBox(width: 20.0),
                Expanded(
                  child: _isFollowSelected
                      ? _buildClickableCardWithImageAndText(
                    merchant[0].concernImage[2],
                    merchant[0].concernText[2],
                    merchant[0].DetailsPhoto[2],
                  )
                      : _buildClickableCardWithImageAndText(
                    merchant[0].recommendImage[2],
                    merchant[0].recommendText[2],
                    merchant[0].DetailsPhoto[6],
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: _isFollowSelected
                      ? _buildClickableCardWithImageAndText(
                    merchant[0].concernImage[3],
                    merchant[0].concernText[3],
                    merchant[0].DetailsPhoto[3],
                  )
                      : _buildClickableCardWithImageAndText(
                    merchant[0].recommendImage[3],
                    merchant[0].recommendText[3],
                    merchant[0].DetailsPhoto[7],
                  ),
                ),
                const SizedBox(width: 20.0),
              ],
            ),
            const SizedBox(height: 25.0),
          ],
        ),
      ),
    );
  }

  Widget _buildClickableCardWithImageAndText(String imagePath, String text,String DetailsPath) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PostDetailsPage(imagePath: DetailsPath,)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: MediaQuery.of(context).size.width / 2 * 0.75,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15.0),
                  topRight: Radius.circular(15.0),
                  bottomLeft: Radius.circular(15.0),
                  bottomRight: Radius.circular(15.0),
                ),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 15.0),
          ],
        ),
      ),
    );
  }
}

