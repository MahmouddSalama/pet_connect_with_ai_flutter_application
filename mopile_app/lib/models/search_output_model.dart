class SearchOutputModel {
  final double distance_km;
  final String postId;
  final double similarity;

  // Constructor
  SearchOutputModel({
    required this.distance_km,
    required this.postId,
    required this.similarity,
  });

  // Convert the model to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'distance_km': distance_km,
      'postid': postId,
      'similarity': similarity,
    };
  }

  // Create an instance from a JSON map
  factory SearchOutputModel.fromJson(json) {
    return SearchOutputModel(
      distance_km: json['distance_km'],
      postId: json['postid'],
      similarity: json['similarity'],
    );
  }
}
