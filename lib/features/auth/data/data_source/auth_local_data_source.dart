import 'package:kira/core/cache_services/secure_storage/secure_storage_key.dart';

abstract class AuthLocalDataSource {
  final SecureStorageService secureStorage;

  AuthLocalDataSource({required this.secureStorage});
  // Future<void> putAccessToken(String value);

  // Future<void> putRefreshToken(String value);

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });
  Future<void> clearTokens();
}

class AuthLocalDataSourceImp extends AuthLocalDataSource {
  AuthLocalDataSourceImp({required super.secureStorage});
  @override
  // Future<void> putAccessToken(String value) async {
  //   await secureStorage.write(key: SecureStorageKey.accessToken, value: value);
  // }
  // @override
  // Future<void> putRefreshToken(String value) async {
  //   await secureStorage.write(key: SecureStorageKey.refreshToken, value: value);
  // }
  @override
  Future<String?> getAccessToken() async {
    return await secureStorage.read(key: SecureStorageKey.accessToken);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.read(key: SecureStorageKey.refreshToken);
  }

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      secureStorage.write(
        key: SecureStorageKey.accessToken,
        value: accessToken,
      ),

      secureStorage.write(
        key: SecureStorageKey.refreshToken,
        value: refreshToken,
      ),
    ]);
  }

  @override
  Future<void> clearTokens() async {
    await Future.wait([
      secureStorage.delete(key: SecureStorageKey.accessToken),
      secureStorage.delete(key: SecureStorageKey.refreshToken),
    ]);
  }
}
