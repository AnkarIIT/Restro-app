import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatbotScreen extends StatefulWidget {
  @override
  _ChatbotScreenState createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Hi Ankar! I\'m your Foodies AI assistant. How can I help you today?',
      'isBot': true,
    },
  ];

  void _sendMessage() {
    if (_controller.text.isEmpty) return;

    setState(() {
      _messages.add({
        'text': _controller.text,
        'isBot': false,
      });
    });

    String userText = _controller.text.toLowerCase();
    _controller.clear();

    // Simulated AI Response
    Future.delayed(Duration(seconds: 1), () {
      String botResponse = "I'm not sure about that, but our team can help! Or ask me about 'order status', 'refunds', or 'menu'.";
      
      if (userText.contains("order")) {
        botResponse = "Your last order #5521 is being prepared and will arrive in 20 mins!";
      } else if (userText.contains("refund")) {
        botResponse = "I've initiated a support ticket for your last refund request. You'll hear from us in 24 hours.";
      } else if (userText.contains("menu") || userText.contains("suggest")) {
        botResponse = "Based on your taste, I recommend our 'Sushi Platter' or 'Classic Burger'!";
      } else if (userText.contains("hi") || userText.contains("hello")) {
        botResponse = "Hello! Ready to order something delicious?";
      }

      setState(() {
        _messages.add({
          'text': botResponse,
          'isBot': true,
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: Row(
          children: [
            CircleAvatar(backgroundColor: Colors.orange[100], child: Icon(Icons.smart_toy, color: Colors.orange)),
            SizedBox(width: 10),
            Text("Foodies AI", style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg['isBot'] ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    margin: EdgeInsets.only(bottom: 15),
                    padding: EdgeInsets.all(15),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
                    decoration: BoxDecoration(
                      color: msg['isBot'] ? Colors.grey[100] : Colors.black,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                        bottomLeft: msg['isBot'] ? Radius.zero : Radius.circular(20),
                        bottomRight: msg['isBot'] ? Radius.circular(20) : Radius.zero,
                      ),
                    ),
                    child: Text(
                      msg['text'],
                      style: GoogleFonts.outfit(
                        color: msg['isBot'] ? Colors.black : Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      filled: true,
                      fillColor: Colors.grey[50],
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none),
                      contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: _sendMessage,
                  backgroundColor: Colors.black,
                  mini: true,
                  child: Icon(Icons.send, color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
