class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  ChatMessage(this.text, {required this.isUser, DateTime? time})
      : time = time ?? DateTime.now();

  String get timeLabel =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
}
