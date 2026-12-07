import '../config/app_config.dart';

class Validators {
  Validators._();

  /// Mengembalikan pesan error, atau null jika pesan valid.
  static String? message(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Pesan tidak boleh kosong.';
    if (text.length > AppConfig.maxMessageLength) {
      return 'Pesan terlalu panjang (maks ${AppConfig.maxMessageLength} karakter).';
    }
    return null;
  }
}
