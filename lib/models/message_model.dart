class MessageModel {
  final String message;
  String id;

  MessageModel(this.message, this.id);
  factory MessageModel.fromJson(jsonData) {
    return MessageModel(jsonData["message"], jsonData["id"]);
  }
}
