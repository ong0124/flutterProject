import 'package:flutter/material.dart';
List<Map<String, String>> list1 = [
  {'message': '华侨大学', 'jiage': '+100','riqi':'2024年4月3日17:00'},
  {'message': '华侨大学', 'jiage': '+100','riqi':'2024年4月4日18:00'},
  {'message': '华侨大学', 'jiage': '+100','riqi':'2024年4月5日19:00'},
  {'message': '华侨大学', 'jiage': '+100','riqi':'2024年4月6日20:10'},
];

class paymentList extends StatefulWidget {

  @override
  _paymentListState createState() => _paymentListState();
}

class _paymentListState extends State<paymentList> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];


  @override
  void initState() {
    super.initState();
    for (int i = 0; i < list1.length; i++) {
      _addMessage(list1[i]['message']!, true, list1[i]['jiage']!, list1[i]['riqi']!);
    }
  }

  void _addMessage(String message, bool isUserMessage, String jiage, String riqi) {
    setState(() {
      _messages.add({
        'message': message,
        'isUserMessage': 'images/hqUNi.png',
        'jiage': jiage,
        'riqi': riqi,
      });
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // 隐藏键盘
      },
      child: Scaffold(
        backgroundColor: Color.fromRGBO(234, 209, 201, 1.0),
        appBar: AppBar(
          backgroundColor: Color.fromRGBO(234, 209, 201, 1.0),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context); // 返回上一页
            },
          ),
          title: Text('账单'),
          centerTitle: true,
        ),
        body: Column(
          children: <Widget>[
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: ListView.builder(
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage(_messages[_messages.length - index - 1]['isUserMessage']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Container(
                        width: (_messages[_messages.length - index - 1]['message']!.length * 10.0 + 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _messages[_messages.length - index - 1]['message']!,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                  ),
                                ),
                                Text(
                                  _messages[_messages.length - index - 1]['jiage']!,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                            Text(
                              _messages[_messages.length - index - 1]['riqi']!,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Container(
                              height: 1,
                              width: 300,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}
