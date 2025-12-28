import 'package:chatapp/constant.dart';
import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.messageText});
  final String messageText;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.only(left: 16, right: 32, top: 16, bottom: 16),
        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: kprimaryColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
            bottomLeft: Radius.circular(25),
          ), // Optional: rounded corners
        ),
        child: Text(
          messageText,
          style: TextStyle(fontSize: 16, color: Colors.white),
          overflow: TextOverflow.visible,
        ),
      ),
    );
  }
}

class ChatBubbleForFreand extends StatelessWidget {
  const ChatBubbleForFreand({super.key, required this.messageText});
  final String messageText;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.only(left: 16, right: 32, top: 16, bottom: 16),
        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 5, 132, 136),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
            bottomRight: Radius.circular(25),
          ), // Optional: rounded corners
        ),
        child: Text(
          messageText,
          style: TextStyle(fontSize: 16, color: Colors.white),
          overflow: TextOverflow.visible,
        ),
      ),
    );
  }
}
