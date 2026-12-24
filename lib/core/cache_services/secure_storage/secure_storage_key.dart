import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class SecureStorageKey {
  static const String accessToken = "accessToken";
  static const String refreshToken = "refreshToken";
}
class SecureStorageService {
  late final FlutterSecureStorage storage;

  SecureStorageService() {
    storage = const FlutterSecureStorage(
      aOptions: AndroidOptions(),
      iOptions: IOSOptions(accessibility: KeychainAccessibility.unlocked),
    );
  }

  Future<void> write({
    required String key,
    required String value,
  }) async {
    await storage.write(key: key, value: value);
  }

  Future<String?> read({
    required String key,
  }) async {
    return await storage.read(key: key);
  }


  Future<void> delete({
    required String key,
  }) async {
    await storage.delete(key: key);
  }

  Future<void> deleteAll() async {
    await storage.deleteAll();
  }
}