import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:kira/core/cache_services/secure_storage/secure_storage_key.dart';
import 'package:kira/core/network/api_endpoints.dart';
import 'package:kira/features/auth/data/models/response/refresh_token_response.dart';

enum SessionStatus { authenticated, unauthenticated }

class TokenService {
  TokenService({required this.storage, required this.refreshDio});

  final SecureStorageService storage;
  final Dio refreshDio; // من غير AuthInterceptor

  /// بيتنادى مرة واحدة وقت فتح التطبيق
  Future<SessionStatus> checkSession() async {
    final refreshToken = await storage.read(key: SecureStorageKey.refreshToken);
    if (refreshToken == null || refreshToken.isEmpty) {
      await clear();
      return SessionStatus.unauthenticated;
    }

    final access = await storage.read(key: SecureStorageKey.accessToken);
    if (access != null && access.isNotEmpty && !isExpired(access)) {
      return SessionStatus.authenticated;
    }

    try {
      final token = await refresh().timeout(const Duration(seconds: 5));
      return token == null
          ? SessionStatus.unauthenticated
          : SessionStatus.authenticated;
    } catch (_) {
      // مفيش نت / السيرفر واقع / timeout: مقدرناش نتأكد
      return SessionStatus.authenticated; // شوف الملاحظة تحت
    }
  }

  /// access token جديد، أو null لو الجلسة انتهت فعلًا.
  /// بيعمل rethrow لأخطاء النت والسيرفر.
  Future<String?> refresh() async {
    final refreshToken = await storage.read(key: SecureStorageKey.refreshToken);
    if (refreshToken == null || refreshToken.isEmpty) {
      await clear();
      return null;
    }

    try {
      final res = await refreshDio.post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );
      final model = RefreshTokenResponse.fromJson(res.data);

      await storage.write(
          key: SecureStorageKey.accessToken, value: model.accessToken);
      await storage.write(
          key: SecureStorageKey.refreshToken, value: model.refreshToken);
      return model.accessToken;
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 400 || code == 401 || code == 403) {
        await clear();
        return null;
      }
      rethrow;
    }
  }

  Future<void> clear() async {
    await storage.delete(key: SecureStorageKey.accessToken);
    await storage.delete(key: SecureStorageKey.refreshToken);
  }

  bool isExpired(String token, {int leewaySeconds = 30}) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return true;
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      ) as Map<String, dynamic>;
      final exp = payload['exp'];
      if (exp is! int) return true;
      final expiry =
          DateTime.fromMillisecondsSinceEpoch(exp * 1000, isUtc: true);
      return DateTime.now()
          .toUtc()
          .isAfter(expiry.subtract(Duration(seconds: leewaySeconds)));
    } catch (_) {
      return true;
    }
  }
}