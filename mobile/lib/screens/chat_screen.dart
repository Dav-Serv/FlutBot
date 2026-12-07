import 'package:flutter/material.dart';

import '../config/app_config.dart';
import '../config/dependency_injector.dart';
import '../models/chat_message.dart';
import '../repositories/chat_repository.dart';
import '../services/api_service.dart';
import '../utils/logger.dart';
import '../utils/validators.dart';
import '../widgets/chat_header.dart';
import '../widgets/chat_input.dart';
import '../widgets/dot_background.dart';
import '../widgets/message_list.dart';
import '../widgets/suggestion_chips.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatRepository _repository = DependencyInjector.chatRepository;
  final List<ChatMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();
  bool _loading = false;

  static const List<String> _suggestions = [
    'siapa namamu',
    'gimana cara vibe coding',
    'apa itu vibe coding',
    'halo',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _send([String? preset]) async {
    if (_loading) return;
    final text = (preset ?? _controller.text).trim();

    final error = Validators.message(text);
    if (error != null) {
      if (text.isNotEmpty) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(error)));
      }
      return;
    }

    setState(() {
      _messages.add(ChatMessage(text, isUser: true));
      _loading = true;
    });
    _controller.clear();
    _scrollToBottom();

    ChatMessage reply;
    try {
      reply = await _repository.sendMessage(text);
    } on ApiException catch (e) {
      reply = ChatMessage(e.message, isUser: false);
    } catch (e) {
      Logger.e('Gagal mengirim pesan', e);
      reply = ChatMessage('Terjadi kesalahan tak terduga.', isUser: false);
    }
    if (!mounted) return;

    setState(() {
      _messages.add(reply);
      _loading = false;
    });
    _scrollToBottom();
  }

  void _reset() {
    setState(() {
      _messages.clear();
      _loading = false;
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: DotBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 12),
                      child: Text(
                        'FlutBot',
                        style: TextStyle(
                          color: Color(0xFFD5D5DA),
                          fontSize: 15,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    Expanded(child: _buildCard()),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black38, blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ChatHeader(onRefresh: _reset),
          const Divider(height: 1, thickness: 1, color: AppColors.border),
          Expanded(
            child: MessageList(
              controller: _scroll,
              messages: _messages,
              loading: _loading,
            ),
          ),
          const Divider(height: 1, thickness: 1, color: AppColors.border),
          SuggestionChips(suggestions: _suggestions, onSelected: _send),
          ChatInput(controller: _controller, onSend: _send),
        ],
      ),
    );
  }
}
