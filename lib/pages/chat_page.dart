import 'package:chatapp/constant.dart';
import 'package:chatapp/models/message_model.dart';
import 'package:chatapp/pages/chat_bubble.dart';
import 'package:chatapp/widgets/custom_chat_textfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});
  //00000000000000000000000000000000000000000000000000
  final String currentUserEmail = FirebaseAuth.instance.currentUser!.email!;
  //0000000000000000000000000000000000000000000000000

  static String id = "chat_page";
  final CollectionReference messages = FirebaseFirestore.instance.collection(
    kmessageCollectionD,
  );
  static ScrollController scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    var emailFromLogin = FirebaseAuth.instance.currentUser!.email;

    // if (emailFromLogin == null) {
    //   emailFromLogin=
    // } else {
    //   log("No email provided from login.");
    // }
    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy(kcreatedAtF, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<MessageModel> messageList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messageList.add(MessageModel.fromJson(snapshot.data!.docs[i]));
          }
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                },
                icon: Icon(Icons.logout_outlined),
              ),
              centerTitle: true, // Crucial for centering across platforms
              title: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image(height: 50, image: AssetImage(kimage)),
                    Text(
                      "Hpaypna",
                      style: TextStyle(
                        fontFamily: "Pacifico",
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              backgroundColor: kprimaryColor, // Example background color
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: ChatPage.scrollController,
                    itemCount: messageList.length,
                    itemBuilder: (BuildContext context, int index) {
                      if (messageList[index].id ==
                          FirebaseAuth.instance.currentUser!.email) {
                        return ChatBubble(
                          messageText: messageList[index].message,
                        );
                      } else {
                        return ChatBubbleForFreand(
                          messageText: messageList[index].message,
                        );
                      }
                    },
                  ),
                ),
                CustomChatTextfield(id: emailFromLogin!),
              ],
            ),
          );
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
