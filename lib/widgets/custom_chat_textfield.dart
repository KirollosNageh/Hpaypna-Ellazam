import 'package:chatapp/constant.dart';
import 'package:chatapp/pages/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CustomChatTextfield extends StatelessWidget {
  CustomChatTextfield({super.key, required this.id});
  final CollectionReference messages = FirebaseFirestore.instance.collection(
    kmessageCollectionD,
  );
  final TextEditingController controller = TextEditingController();
  String textMessage = "";
  final String id;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      child: TextField(
        controller: controller,
        onChanged: (value) {
          textMessage = value;
        },
        decoration: InputDecoration(
          hintText: 'Type your message...',
          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: kprimaryColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: kprimaryColor, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: kprimaryColor, width: 2),
          ),
          suffixIcon: IconButton(
            icon: Icon(Icons.send, color: kprimaryColor),
            onPressed: () {
              messages.add({
                kmessageF: textMessage,
                kcreatedAtF: DateTime.now(),
                "id": id,
              });
              controller.clear();
              ChatPage.scrollController.animateTo(
                0,
                duration: Duration(seconds: 1),
                curve: Curves.easeIn,
              );
            },
          ),
        ),
      ),
    );
  }
}
