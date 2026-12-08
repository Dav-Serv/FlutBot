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
    'siapa yang buat kamu',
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
      backgroundColor: AppColors.card,
      body: SafeArea(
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
      ),
    );
  }
}