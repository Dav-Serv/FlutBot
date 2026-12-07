import '../models/chat_message.dart';

abstract class ChatRepository {
  /// Kirim pertanyaan ke chatbot dan kembalikan balasan bot.
  /// Melempar [ApiException] jika gagal.
  Future<ChatMessage> sendMessage(String input);
}
