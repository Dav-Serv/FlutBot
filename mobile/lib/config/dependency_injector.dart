import '../repositories/chat_repository.dart';
import '../repositories/chat_repository_impl.dart';
import '../services/api_service.dart';

/// Service locator sederhana (tanpa package tambahan).
/// Panggil [DependencyInjector.init] satu kali di main().
class DependencyInjector {
  DependencyInjector._();

  static late final ApiService apiService;
  static late final ChatRepository chatRepository;

  static void init() {
    apiService = ApiService();
    chatRepository = ChatRepositoryImpl(apiService);
  }
}
