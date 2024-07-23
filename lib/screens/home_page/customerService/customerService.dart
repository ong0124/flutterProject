import 'package:flutter/material.dart';


class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];

  get leading => null;

  void _addMessage(String message, bool isUserMessage) {
    setState(() {
      _messages.add({
        'message': message,
        'isUserMessage': 'images/2X/Home01.png',
      });
      // Simulate automatic reply
      _messages.add({
        'message': '感谢您的消息，我们会尽快回复您。',
        'isUserMessage': 'images/2X/aa.jpg',
      });
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(234, 209, 201, 1.0),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(234, 209, 201, 1.0),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Navigate back when back button is pressed
          },
        ),
        title: Text('智能客服'),
        centerTitle: true, // Center align the title
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  if(index%2==0){
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: ListTile(
                            title: Container(
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.0),
                                color: Colors.blue,
                              ),
                              width: (_messages[index]['message']!.length * 1.0) + 0, // 根据文本长度动态设置容器宽度
                              child: Text(
                                _messages[index]['message']!,
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 50, // 设置头像的宽度
                          height: 50, // 设置头像的高度
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage(_messages[index]['isUserMessage']!), // 使用 'Home01.png' 图像
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    );




                  }
                  else{
                    return ListTile(
                      leading: Container(
                        width: 50, // Set a smaller width for the circular avatar
                        height: 50, // Set a smaller height for the circular avatar
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage( _messages[index]['isUserMessage']!), // Use the 'Home01.png' image
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title:Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.0),
                          color: Colors.blue,
                        ),
                        width: (_messages[index]['message']!.length * 10.0) + 16.0, // 根据文本长度动态设置容器宽度
                        child: Text(
                          _messages[index]['message']!,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  }

                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: '输入您要询问的内容',
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      _addMessage(_controller.text, true);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
