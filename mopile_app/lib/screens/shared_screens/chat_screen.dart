


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../consts_statics/colors.dart';
import '../../models/message_model.dart';
import '../../services/meassage_services.dart';
import '../../widgets/chat_buble.dart';

class ChatScreen extends StatefulWidget {
  final String id;
  ChatScreen({super.key, required this.id});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controlerjf = ScrollController();

  TextEditingController controller = TextEditingController();

  List<MessageModel> messages = [];
  String? text;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final User? auth = FirebaseAuth.instance.currentUser;
    CollectionReference<Map<String, dynamic>> data =
    FirebaseFirestore.instance.collection('posts')
        .doc(widget.id)
        .collection('chats').doc(auth!.uid).collection('chat');

    return Scaffold(
      appBar: AppBar(
        title: Text('Chat'),
        elevation: 0,
      ),

      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
                stream: data.orderBy('timestamp',descending: true).snapshots(),
                builder: (context, snapshot) {
                  if(snapshot.hasData){
                    messages=[];
                    snapshot.data!.docs.forEach((doc) {
                      messages.add(
                          MessageModel.fromJson(doc.data() as Map<String, dynamic>));
                    });
                    return ListView.builder(
                      controller: controlerjf,
                      physics: const BouncingScrollPhysics(),
                      reverse: true,
                      itemCount: messages.length,
                      itemBuilder: (context, i) {
                        return ChatBuble(
                          message: messages[i],
                        );
                      },
                    );
                  }
                  else{
                    return Center(child: CircularProgressIndicator(color: Colors.black,),);
                  }
                }
            ),

          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller:controller ,
              onChanged: (data) {

                setState(() {});
              },
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "Send Message",
                suffixIcon:loading? CircularProgressIndicator(color: KprimaryColor,) :  IconButton(
                  onPressed: ()async {

                    controlerjf.animateTo(
                      controlerjf.position.minScrollExtent,
                      duration: Duration(seconds: 1),
                      curve: Curves.fastOutSlowIn,
                    );

                    MessageModel message = MessageModel(
                      id: Uuid().v4(),
                      messagebodey: controller.text,
                      userId: auth!.uid,
                    );
                    MessageService.sendMessage(message: message,id: widget.id);
                    controller.clear();
                  },
                  icon: const Icon(
                    Icons.send,
                    color: Color(0xff314F6A),
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xff314F6A),
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xff314F6A),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
