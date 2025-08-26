
import 'package:hive_flutter/adapters.dart';

class TokenManager {
  static const String _tokenBoxName = 'token_box';
  static const String _tokenKey = 'auth_token';

  static Box? _tokenBox;

  // تهيئة Hive
  static Future<void> init() async {
    await Hive.initFlutter();
    _tokenBox = await Hive.openBox(_tokenBoxName);
  }

  // حفظ التوكين
  static Future<void> saveToken(String token) async {
    await _tokenBox?.put(_tokenKey, token);
  }

  // استرداد التوكين
  static String? getToken() {
    return _tokenBox?.get(_tokenKey);
  }


  // التحقق من وجود التوكين
  static bool hasToken() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }

  // حذف التوكين
  static Future<void> deleteToken() async {
    await _tokenBox?.delete(_tokenKey);
  }

  // حذف جميع التوكينات
  static Future<void> clearAllTokens() async {
    await _tokenBox?.clear();
  }

  // إغلاق الـ Box
  static Future<void> close() async {
    await _tokenBox?.close();
  }
}