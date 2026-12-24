import 'package:dio/dio.dart';
import 'package:kira/core/cache_services/secure_storage/secure_storage_key.dart';
import 'package:kira/core/network/token_service.dart';

/// QueuedInterceptor: لو 5 ريكويستات اتبعتوا مع بعض والتوكن expired،
/// واحد بس هيعمل refresh والباقي يستنى ويستخدم التوكن الجديد.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required this.dio,
    required this.tokenService,
    required this.storage,
    required this.onSessionExpired,
  });

  final Dio dio;
  final TokenService tokenService;
  final SecureStorageService storage;
  final void Function() onSessionExpired;

  // ---------- onRequest ----------
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['tokenRequired'] != true) {
      return handler.next(options);
    }

    String? token = await storage.read(key: SecureStorageKey.accessToken);

    if (token == null || token.isEmpty || tokenService.isExpired(token)) {
      try {
        token = await tokenService.refresh(); // null = الجلسة خلصت
      } on DioException catch (e) {
        // مفيش نت / السيرفر واقع: فشّل الريكويست بس، متعملش logout
        return handler.reject(e.copyWith(requestOptions: options));
      }

      if (token == null) {
        onSessionExpired(); // -> Login
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response(requestOptions: options, statusCode: 401),
          ),
        );
      }
    }

    options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  // ---------- onError (احتياطي: السيرفر رفض التوكن رغم إنه شكله صالح) ----------
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final opts = err.requestOptions;

    if (err.response?.statusCode != 401 ||
        opts.extra['tokenRequired'] != true ||
        opts.extra['retried'] == true) {
      return handler.next(err);
    }

    try {
      // ممكن ريكويست تاني يكون عمل refresh فعلًا
      final current = await storage.read(key: SecureStorageKey.accessToken);
      String? token;
      if (current != null &&
          opts.headers['Authorization'] != 'Bearer $current') {
        token = current;
      } else {
        token = await tokenService.refresh();
      }

      if (token == null) {
        onSessionExpired();
        return handler.next(err);
      }

      opts.headers['Authorization'] = 'Bearer $token';
      opts.extra['retried'] = true; // عشان منعملش loop
      handler.resolve(await dio.fetch(opts));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}
