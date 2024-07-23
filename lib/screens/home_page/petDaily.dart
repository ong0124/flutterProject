import 'package:flutter/material.dart';

List<String> beijing = [
  'images/2X/Home01.png', 'images/2X/Home02.jpg', 'images/2X/Home03.jpg',
];

class PetDaily extends StatefulWidget {
  @override
  _PetDailyState createState() => _PetDailyState();
}
class _PetDailyState extends State<PetDaily> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];

  get leading => null;

  void _addMessage(String message, bool isUserMessage) {
    setState(() {
      _messages.add({
        'message': message,
        'isUserMessage': '2024年4月3日',
      });
      // Simulate automatic reply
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
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    content: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              decoration: InputDecoration(
                                hintText: '输入日志',
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.send),
                            onPressed: () {
                              if (_controller.text.isNotEmpty) {
                                _addMessage(_controller.text, true);
                                Navigator.pop(context); // Close the dialog after sending
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
        title: Text('宠物日志'),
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
                  return ListTile(
                    title: Container(
                      padding: EdgeInsets.all(8.0),
                      width: (_messages[_messages.length - index - 1]['message']!.length * 10.0) + 16.0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start, // Align children to the start (left)
                        children: [
                          Row( // Add a Row to align '123' text to the left
                            mainAxisAlignment: MainAxisAlignment.start, // Align '123' text to the left
                            children: [
                              Text(
                                _messages[_messages.length - index - 1]['isUserMessage']!,
                                style: TextStyle(fontSize: 30), // Increase font size to 30
                              ), // Text '123' aligned to the left
                            ],
                          ),
                          SizedBox(height: 10), // Add some space between the '123' text and the photo
                          Image.asset(beijing[(_messages.length - index - 1)%beijing.length]), // Display the photo above the '123' text
                          Text(
                            _messages[_messages.length - index - 1]['message']!,
                            style: TextStyle(color: Colors.brown),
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
    );
  }

}
