import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mopile_app/models/post_model.dart';

class PostService {
  final String apiUrl = 'http://192.168.1.5:5000/';

   Future<String> addPet(PostModel post) async {
    print('h???????????????????????????????????????????????');
    try {
      print(post.toJson());
      http.Response response = await http.post(
        Uri.parse(apiUrl+'add_pet'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(
          post.toJson()
        ),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        print( data['outcome']);
        return data['outcome'];
      } else {
        print(response.statusCode);
        return "Error: Unable to get response";
      }
    } catch (e) {
      return "Failed to connect to server";
    }
  }
}
