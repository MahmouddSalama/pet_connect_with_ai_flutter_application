import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/message_model.dart';

class MessageService {

  static Future<void> sendMessage({ required MessageModel message,required String id}) async {
    try {
      final User? auth = FirebaseAuth.instance.currentUser;
      await FirebaseFirestore.instance.collection('posts').doc(id).
      collection('chats').doc(auth!.uid).collection('chat').add({
        'id': message.id,
        'messagebodey': message.messagebodey,
        'userId': message.userId,
        'timestamp': Timestamp.now(), // Example: adding a timestamp
      });
    } catch (e) {
      print('Error sending message: $e');
      // Handle error as needed
    }
  }
}
