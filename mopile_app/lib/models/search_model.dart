class SearchModel {
  final String city;
  final String color;
  final String gender;
  final String breeds;
  final double long;
  final double late;
  final double radius;
  final String size;
  final String hair;
  final bool distinctive;
  final String eyeColor;

  // Constructor with all required parameters
  SearchModel({
    required this.city,
    required this.color,
    required this.gender,
    required this.breeds,
    required this.long,
    required this.late,
    required this.radius,
    required this.size,
    required this.hair,
    required this.distinctive,
    required this.eyeColor,
  });

  // Convert the model to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'color': color,
      'gender': gender,
      'breeds': breeds,
      'long': long,
      'late': late,
      'radius': radius,
      'size': size,
      'hair': hair,
      'distinctive': distinctive,
      'eyeColor': eyeColor,
    };
  }

  // Create a model from a JSON map
  factory SearchModel.fromJson(Map<String, dynamic> json) {
    return SearchModel(
      city: json['city'],
      color: json['color'],
      gender: json['gender'],
      breeds: json['breeds'],
      long: json['long'],
      late: json['late'],
      radius: json['radius'],
      size: json['size'],
      hair: json['hair'],
      distinctive: json['distinctive'],
      eyeColor: json['eyeColor'],
    );
  }
}
