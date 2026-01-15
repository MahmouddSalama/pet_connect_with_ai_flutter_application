import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/post_model.dart';

class PostSErvices {
  static Future<String?> uploadImageToFirebase(File imageFile) async {
    String? imageUrl;

    try {
      final file = imageFile;
      final fileName = "uploads/${DateTime
          .now()
          .millisecondsSinceEpoch}.jpg";

      try {
        await Supabase.instance.client.storage
            .from("Images") // Replace with actual bucket name
            .upload(fileName, file);

        imageUrl = await Supabase.instance.client.storage
            .from("Images")
            .getPublicUrl(fileName);

        print("✅ File uploaded successfully: $imageUrl");
      } catch (e) {
        print("❌ Upload failed: $e");
      }
    } catch (e) {
      print(e);
    }
    return imageUrl;
  }
  static Future<void> uploadPost(PostModel post) async {
    try {
      // Access Firestore instance
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      print('uploadPostuploadPostuploadPostuploadPost');
      // Add the post to the 'posts' collection
      await firestore.collection('posts')
          .add(post.toJson());

      print('Post uploaded successfully!');
    } catch (e) {
      print('Error uploading post: $e');
    }
  }
}