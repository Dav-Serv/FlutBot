import 'package:flutter/material.dart';

import '../models/chat_message.dart';
import 'message_bubble.dart';
import 'typing_bubble.dart';

class MessageList extends StatelessWidget {
  final ScrollController controller;
  final List<ChatMessage> messages;
  final bool loading;

  const MessageList({
    super.key,
    required this.controller,
    required this.messages,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    final extra = loading ? 1 : 0;
    return ListView.builder(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
      itemCount: messages.length + extra,
      itemBuilder: (context, i) {
        if (i >= messages.length) return const TypingBubble();
        return MessageBubble(message: messages[i]);
      },
    );
  }
}
