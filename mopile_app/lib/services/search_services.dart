import 'package:mopile_app/models/search_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';


class SearchService {
  final String apiUrl = 'http://192.168.1.4:5000/';

  Future  filterPet(SearchModel model) async {
    print('h???????????????????????????????????????????????');

      print(model.toJson());
      http.Response response = await http.post(
        Uri.parse(apiUrl+'filter'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(
            model.toJson()
        ),
      );
        var data = jsonDecode(response.body);

        return data['outcome'];


  }
}
