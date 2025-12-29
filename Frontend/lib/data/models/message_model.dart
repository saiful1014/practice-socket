import '../../domain/entities/message.dart';

class MessageModel extends Message {
  const MessageModel({
    required super.text,
    required super.senderId,
    required super.isMine,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json, String? mySocketId) {
    return MessageModel(
      text: json['text'] as String,
      senderId: json['id'] as String,
      isMine: json['id'] == mySocketId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'id': senderId,
      'isMine': isMine,
    };
  }

  Message toEntity() {
    return Message(
      text: text,
      senderId: senderId,
      isMine: isMine,
    );
  }
}
