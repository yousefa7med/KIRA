import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:kira/core/cache_services/secure_storage/secure_storage_key.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/di/di.dart';
import 'package:kira/core/network/auth_interceptor.dart';
import 'package:kira/core/network/token_service.dart';

class DioClient {
  late final Dio dio;
  late final Dio refreshDio;
  late final TokenService tokenService;
  DioClient() {
    final options = BaseOptions(
      baseUrl: "https://kira-api.runasp.net",
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );
    dio = Dio(options);
    refreshDio = Dio(options);
    final storage = getIt<SecureStorageService>();
    tokenService = TokenService(storage: storage, refreshDio: refreshDio);

    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        tokenService: tokenService,
        storage: storage,
        onSessionExpired: () => AppRouter.router.goNamed(AppRoutesNames.login),
      ),
    );
    if (kDebugMode) {
      final logInterceptor = LogInterceptor(
        request: true,
        requestUrl: true,
        requestHeader: false,
        requestBody: false,
        responseHeader: false,
        responseBody: true,
        error: true,
        logPrint: (object) => log(object.toString()),
      );
      dio.interceptors.add(logInterceptor);
      refreshDio.interceptors.add(logInterceptor);
    }
  }
}
