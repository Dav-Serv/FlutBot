import '../models/chat_message.dart';
import '../services/api_service.dart';
import 'chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ApiService _api;
  ChatRepositoryImpl(this._api);

  @override
  Future<ChatMessage> sendMessage(String input) async {
    final body = await _api.get({'input': input});
    final text = (body['response'] ?? '...').toString();
    return ChatMessage(text, isUser: false);
  }
}
