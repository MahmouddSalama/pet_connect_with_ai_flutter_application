class PostModel {
  final String color;
  final String gender;
  final String breeds;
  final String hair;
  final String size;
  final String eye_color;
  final bool have_disease;
  final String disease;
  final double long;
  final double late;
  final String userid;
  final String postid;
  final String city;
  String imageUrl;

  PostModel({
    required this.city,
    required this.postid,
    required this.disease,
    required this.userid,
    required this.color,
    required this.gender,
    required this.breeds,
    required this.hair,
    required this.size,
    required this.eye_color,
    required this.have_disease,
    required this.long,
    required this.late,
    required this.imageUrl
  });

  factory PostModel.fromJson(json) {
    return PostModel(
      city: json['City'],
      postid: json['postid'],
      disease: json['disease'],
      userid: json['userid'],
      color: json['color'],
      gender: json['gender'],
      breeds: json['breeds'],
      hair: json['hair'],
      size: json['size'],
      eye_color: json['eye_color'],
      have_disease: json['have_disease'],
      long: json['long'],
      // Ensures double type
      late: json['late'], // Ensures double type
      imageUrl: json['imageUrl']??""
    );
  }
  Map <String,dynamic>toJson() {
    return {
      'City':city,
      'postid':postid,
      'color': color,
      'gender': gender,
      'breeds': breeds,
      'hair': hair,
      'size': size,
      'eye_color': eye_color,
      'have_disease': have_disease,
      'disease': disease,
      'long': long,
      'late': late,
      'userid': userid,
      'imageUrl':imageUrl
    };
  }
}
