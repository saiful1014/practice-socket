class Message {
  final String text;
  final String senderId;
  final bool isMine;

  const Message({
    required this.text,
    required this.senderId,
    required this.isMine,
  });
}
