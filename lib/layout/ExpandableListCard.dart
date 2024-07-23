import 'package:flutter/material.dart';
import '../screens/boarding_page/shopPage2.dart';
import '../screens/boarding_page/shopdata.dart';

class ExpandableListCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: const Color.fromRGBO(245, 231, 227, 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
                color: Color.fromRGBO(150, 104, 87, 1.0),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '  全部',
                        style: TextStyle(
                          color: Color.fromRGBO(245, 231, 227, 1.0),
                          fontSize: 16.0,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // 添加您想要的功能
                        },
                        icon: const Icon(
                          Icons.keyboard_arrow_down,
                          size: 26.0,
                        ),
                        color: const Color.fromRGBO(245, 231, 227, 1.0),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 8.0),
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(width: 10.0),
                        ElevatedButton(
                          onPressed: () {
                            // 推荐功能
                          },
                          style: ElevatedButton.styleFrom(
                            primary: const Color.fromRGBO(171, 139, 128, 1.0),
                            onPrimary: const Color.fromRGBO(245, 231, 227, 1.0),
                            minimumSize: const Size(25, 25),
                          ),
                          child: const Text('推荐',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10.0),
                        ElevatedButton(
                          onPressed: () {
                            // 健康防疫功能
                          },
                          style: ElevatedButton.styleFrom(
                            primary: const Color.fromRGBO(171, 139, 128, 1.0),
                            onPrimary: const Color.fromRGBO(245, 231, 227, 1.0),
                            minimumSize: const Size(25, 25),
                          ),
                          child: const Text('健康防疫',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10.0),
                        ElevatedButton(
                          onPressed: () {
                            // 宠物绝育功能
                          },
                          style: ElevatedButton.styleFrom(
                            primary: const Color.fromRGBO(171, 139, 128, 1.0),
                            onPrimary: const Color.fromRGBO(245, 231, 227, 1.0),
                            minimumSize: const Size(25, 25),
                          ),
                          child: const Text('宠物绝育',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10.0),
                        ElevatedButton(
                          onPressed: () {
                            // 生病就医功能
                          },
                          style: ElevatedButton.styleFrom(
                            primary: const Color.fromRGBO(171, 139, 128, 1.0),
                            onPrimary: const Color.fromRGBO(245, 231, 227, 1.0),
                            minimumSize: const Size(25, 25),
                          ),
                          child: const Text('生病就医',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 10.0),
                        ElevatedButton(
                          onPressed: () {
                            // 日常清洁功能
                          },
                          style: ElevatedButton.styleFrom(
                            primary: const Color.fromRGBO(171, 139, 128, 1.0),
                            onPrimary: const Color.fromRGBO(245, 231, 227, 1.0),
                            minimumSize: const Size(25, 25),
                          ),
                          child: const Text('日常清洁',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: merchants.length,
                itemBuilder: (BuildContext context, int index) {
                  Merchant merchant = merchants[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SpecificMerchantPage(merchant)),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Card(
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(234, 209, 201, 1.0),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Row(
                            children: <Widget>[
                              Container(
                                width: 120,
                                height: 130,
                                margin: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(merchants[index].image01),
                                    fit: BoxFit.cover,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        merchant.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18.0,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: <Widget>[
                                          const Icon(
                                            Icons.star,
                                            color: Colors.orange,
                                            size: 20,
                                          ),
                                          Text(
                                            merchant.rating.toString(),
                                            style: const TextStyle(
                                              color: Color.fromRGBO(236, 93, 3, 1.0),
                                              fontSize: 10,
                                            ),
                                          ),
                                          Text(
                                            '   月售${merchant.sales}+   人均¥${merchant.averagePrice}',
                                            style: const TextStyle(
                                              color: Color.fromRGBO(143, 142, 142, 1.0),
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '起送 ¥${merchant.starting}  配送 约¥${merchant.delivery}',
                                        style: const TextStyle(
                                          color: Color.fromRGBO(143, 142, 142, 1.0),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: merchant.tags1.map((
                                            tag) =>
                                        [
                                          _buildTag(tag),
                                          const SizedBox(width: 5.0),
                                          // 在标签之间添加水平间距
                                        ])
                                            .expand((list) => list)
                                            .toList(),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: merchant.tags2.map((
                                            tag) =>
                                        [
                                          _buildRedOutlineTag(tag),
                                          const SizedBox(width: 5.0),
                                          // 在标签之间添加水平间距
                                        ])
                                            .expand((list) => list)
                                            .toList(),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

//创建标签1
  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(150, 104, 87, 1.0),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Color.fromRGBO(245, 231, 227, 1.0), fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
//创建标签2
  Widget _buildRedOutlineTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        //border: Border.all(color: const Color.fromRGBO(150, 104, 87, 1.0)),
        color: const Color.fromRGBO(168, 126, 111, 1.0),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }

}
