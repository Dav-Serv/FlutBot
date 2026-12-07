import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import '../utils/logger.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Lapisan HTTP mentah: kirim request GET ke backend abot.
class ApiService {
  final http.Client _client;
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> get(Map<String, String> params) async {
    final uri = Uri.parse(AppConfig.baseUrl).replace(queryParameters: {
      'key': AppConfig.apiKey,
      ...params,
    });
    Logger.d('GET ${uri.path} $params');

    try {
      final res = await _client.get(uri).timeout(AppConfig.requestTimeout);
      final decoded = jsonDecode(utf8.decode(res.bodyBytes));
      final body = decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};

      if (res.statusCode == 200) return body;
      throw ApiException(
        'Error ${res.statusCode}: ${body['message'] ?? 'Terjadi kesalahan.'}',
        statusCode: res.statusCode,
      );
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException('Server tidak merespons. Coba lagi nanti.');
    } on FormatException {
      throw const ApiException('Respons server tidak valid.');
    } catch (e) {
      Logger.e('Request gagal', e);
      throw const ApiException(
        'Tidak bisa terhubung ke server. Pastikan backend abot sedang berjalan.',
      );
    }
  }
}
