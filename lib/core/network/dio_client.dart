import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:kira/core/cache_services/secure_storage/secure_storage_key.dart';
import 'package:kira/core/di/di.dart';
import 'package:kira/core/network/api_endpoints.dart';
import 'package:kira/features/auth/data/models/refresh_token_response.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: "https://kira-api.runasp.net",
        connectTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // final tokenRequired = options.extra["tokenRequired"] == true;
          // if (tokenRequired) {
          //   // String? token = await getIt<SecureStorageService>().read(
          //   //   key: SecureStorageKey.accessToken,
          //   // );
          //   if (token == null || token.isEmpty) {
          //     // final refreshToken = await getIt<SecureStorageService>().read(
          //     //   key: SecureStorageKey.refreshToken,
          //     // );
          //     final response = await dio.post(
          //       ApiEndpoints.refreshToken,
          //       data: {"refreshToken": "refreshToken"},
          //     );
          //     final refreshTokenModel = RefreshTokenResponse.fromJson(
          //       response.data,
          //     );
          //     // await getIt<SecureStorageService>().write(
          //     //   key: SecureStorageKey.accessToken,
          //     //   value: refreshTokenModel.accessToken ?? "",
          //     // );
          //     // await getIt<SecureStorageService>().write(
          //     //   key: SecureStorageKey.refreshToken,
          //     //   value: refreshTokenModel.refreshToken ?? "",
          //     // );
          //     token = refreshTokenModel.accessToken;
          //   }
          // options.headers['Authorization'] = 'Bearer $token';
          //   }
          handler.next(options);
        },
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          request: true,
          requestUrl: true,
          requestHeader: false,
          requestBody: false,
          responseHeader: false,
          responseBody: true,
          error: true,
          logPrint: (object) => log(object.toString()),
        ),
      );
    }
  }
}
