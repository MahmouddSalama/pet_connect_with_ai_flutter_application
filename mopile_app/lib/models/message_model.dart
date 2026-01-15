class MessageModel {
  final String id;
  final String messagebodey;
  final String userId;



  MessageModel({
    required this.id,
    required this.messagebodey,
    required this.userId,
  });

  factory MessageModel.fromJson(jsonData) {
    return MessageModel(
      id: jsonData['id'],
      messagebodey: jsonData['messagebodey'],
      userId: jsonData['userId'],
    );
  }
}
