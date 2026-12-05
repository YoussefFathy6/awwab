import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

/// كل طلبات الشبكة تمر من هنا (timeout + fallback بين .min.json و .json).
class ApiClient extends GetxService {
  final http.Client _client = http.Client();
  static const _timeout = Duration(seconds: 15);

  Future<dynamic> getJson(String url) async {
    final res = await _client.get(Uri.parse(url)).timeout(_timeout);
    if (res.statusCode != 200) {
      throw http.ClientException('HTTP ${res.statusCode}', Uri.parse(url));
    }
    // فك JSON الكبير في isolate منفصل حتى لا تهنج الواجهة
    return compute(_decode, utf8.decode(res.bodyBytes));
  }

  /// جرّب `.min.json` ثم `.json` (يوصي به README الخاص بـ hadith-api).
  Future<dynamic> getJsonWithFallback(String urlWithoutExt) async {
    try {
      return await getJson('$urlWithoutExt.min.json');
    } catch (_) {
      return await getJson('$urlWithoutExt.json');
    }
  }

  @override
  void onClose() {
    _client.close();
    super.onClose();
  }
}

dynamic _decode(String body) => jsonDecode(body);
