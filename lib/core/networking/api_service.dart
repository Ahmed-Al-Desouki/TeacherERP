import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../storage/secure_storage_helper.dart';
import 'api_constants.dart';
import 'network_failure_utils.dart';

class ApiService {
  final Dio _dio;
  final Future<String?> Function()? _tenantIdProvider;
  final Future<void> Function()? _onSessionExpired;
  static int _requestCounter = 0;
  Future<String?>? _refreshFuture;

  ApiService({
    String? baseUrl,
    Future<String?> Function()? tenantIdProvider,
    Future<void> Function()? onSessionExpired,
  }) : _tenantIdProvider = tenantIdProvider,
       _onSessionExpired = onSessionExpired,
       _dio = Dio(
         BaseOptions(
           baseUrl: baseUrl ?? ApiConstants.baseUrl,
           connectTimeout: const Duration(seconds: 30),
           sendTimeout: const Duration(seconds: 120),
           receiveTimeout: const Duration(seconds: 60),
           headers: {'Content-Type': 'application/json'},
         ),
       ) {
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(
      QueuedInterceptorsWrapper(
        onRequest: (options, handler) async {
          final requestId = _newRequestId();
          options.headers[ApiConstants.requestIdHeader] = requestId;

          try {
            final skipTenantId =
                options.extra['skipTenantIdHeader'] == true ||
                _isTenantIndependentEndpoint(options.path);
            final teacherId = skipTenantId
                ? null
                : await _tenantIdProvider?.call();
            if (teacherId != null && teacherId.trim().isNotEmpty) {
              options.headers[ApiConstants.teacherIdHeader] = teacherId.trim();
            }
          } catch (error) {
            return handler.reject(
              DioException(requestOptions: options, error: error),
            );
          }

          if (!_isPublicEndpoint(options.path)) {
            final token = await SecureStorageHelper.getAccessToken();
            if (token != null) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }

          _logSafely(
            'REQUEST',
            options.method,
            requestId,
            path: options.uri.path,
          );
          return handler.next(options);
        },

        onResponse: (response, handler) {
          _logSafely(
            'RESPONSE ${response.statusCode}',
            response.requestOptions.method,
            response.requestOptions.headers[ApiConstants.requestIdHeader]
                    as String? ??
                'unknown',
            path: response.requestOptions.uri.path,
          );
          return handler.next(response);
        },

        onError: (DioException e, handler) async {
          _logApiErrorDetails(e);
          _logTransportError(e);
          _logSafely(
            'ERROR ${e.response?.statusCode ?? e.type.name}',
            e.requestOptions.method,
            e.requestOptions.headers[ApiConstants.requestIdHeader] as String? ??
                'unknown',
            path: e.requestOptions.uri.path,
          );

          if (e.response?.statusCode != 401 ||
              _isPublicEndpoint(e.requestOptions.path)) {
            return handler.next(e);
          }

          if (e.requestOptions.extra['authRetry'] == true) {
            await _handleSessionExpired(handler, e);
            return;
          }

          String? accessToken;
          try {
            final currentAccessToken =
                await SecureStorageHelper.getAccessToken();
            final failedAuthorization =
                e.requestOptions.headers['Authorization'] as String?;

            if (currentAccessToken != null &&
                failedAuthorization != 'Bearer $currentAccessToken') {
              accessToken = currentAccessToken;
            } else {
              accessToken = await _refreshAccessToken();
            }
          } catch (_) {
            await _handleSessionExpired(handler, e);
            return;
          }

          if (accessToken == null) {
            await _handleSessionExpired(handler, e);
            return;
          }

          e.requestOptions.headers['Authorization'] = 'Bearer $accessToken';
          e.requestOptions.extra['authRetry'] = true;
          try {
            final response = await _dio.fetch<Object?>(e.requestOptions);
            handler.resolve(response);
          } on DioException catch (retryError) {
            handler.next(retryError);
          }
        },
      ),
    );
  }

  bool _isPublicEndpoint(String path) =>
      path.contains(ApiConstants.login) ||
      path.contains(ApiConstants.registerStudent) ||
      path.contains(ApiConstants.verifyOtp) ||
      path.contains(ApiConstants.activateAssistant) ||
      path.contains(ApiConstants.googleSignIn) ||
      path.contains(ApiConstants.forgotPassword) ||
      path.contains(ApiConstants.verifyResetOtp) ||
      path.contains(ApiConstants.resetPassword) ||
      _isPublicTeacherRequestEndpoint(path) ||
      path.endsWith(ApiConstants.logout) ||
      path.contains(ApiConstants.refresh);

  bool _isTenantIndependentEndpoint(String path) {
    final normalized = path.toLowerCase();
    return normalized.startsWith('auth/') ||
        normalized.startsWith('users/me/') ||
        normalized == 'users/students' ||
        normalized == 'users/verify-otp' ||
        normalized == 'roles/my-roles' ||
        normalized == 'sessions' ||
        normalized.startsWith('sessions/') ||
        normalized.startsWith('notifications') ||
        normalized == 'teachers/mine' ||
        normalized == 'teachers/current/profile' ||
        normalized == 'centers' ||
        normalized.startsWith('centers/') ||
        normalized.startsWith('teacherrequests/') ||
        normalized.startsWith('directory/') ||
        normalized == 'dashboard/administrator' ||
        normalized.startsWith('administration/');
  }

  bool _isPublicTeacherRequestEndpoint(String path) {
    if (!path.startsWith(ApiConstants.teacherRequests)) return false;
    return const ['/submit', '/verify', '/status'].any(path.endsWith);
  }

  String _newRequestId() =>
      '${DateTime.now().toUtc().microsecondsSinceEpoch}-${++_requestCounter}';

  Future<String?> _refreshAccessToken() async {
    final pendingRefresh = _refreshFuture;
    if (pendingRefresh != null) return pendingRefresh;

    final refresh = _performTokenRefresh();
    _refreshFuture = refresh;
    try {
      return await refresh;
    } finally {
      if (identical(_refreshFuture, refresh)) _refreshFuture = null;
    }
  }

  Future<String?> _performTokenRefresh() async {
    final refreshToken = await SecureStorageHelper.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return null;

    final refreshDio = Dio(
      BaseOptions(
        baseUrl: _dio.options.baseUrl,
        connectTimeout: const Duration(seconds: 6),
        sendTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 6),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    try {
      final response = await refreshDio.post<Object?>(
        ApiConstants.refresh,
        data: {'refreshToken': refreshToken},
        options: Options(
          headers: {ApiConstants.requestIdHeader: _newRequestId()},
        ),
      );

      final Object? payload = response.data;
      if (payload is! Map<String, dynamic>) return null;

      final newAccessToken = payload['accessToken'];
      final newRefreshToken = payload['refreshToken'];
      if (newAccessToken is! String ||
          newAccessToken.isEmpty ||
          newRefreshToken is! String ||
          newRefreshToken.isEmpty) {
        return null;
      }

      await SecureStorageHelper.updateTokens(
        newAccessToken: newAccessToken,
        newRefreshToken: newRefreshToken,
        requiresProfileCompletion: payload['requiresProfileCompletion'] is bool
            ? payload['requiresProfileCompletion'] as bool
            : null,
        requiresPasswordSetup: payload['requiresPasswordSetup'] is bool
            ? payload['requiresPasswordSetup'] as bool
            : null,
        timeZoneId: payload['timeZoneId'] is String
            ? payload['timeZoneId'] as String
            : null,
      );
      return newAccessToken;
    } finally {
      refreshDio.close(force: true);
    }
  }

  Future<bool> refreshSession() async {
    try {
      final accessToken = await _refreshAccessToken();
      if (accessToken != null) return true;
    } on DioException catch (error) {
      if (isNetworkUnavailable(error)) return false;
    } catch (_) {
      // A failed refresh invalidates this local session.
    }
    await _clearSession();
    return false;
  }

  void _logSafely(
    String event,
    String method,
    String requestId, {
    required String path,
  }) {
    if (kDebugMode) {
      debugPrint(
        '[API] $event $method ${_redactPathIdentifiers(path)} '
        'requestId=$requestId',
      );
    }
  }

  String _redactPathIdentifiers(String path) {
    final identifier = RegExp(
      r'^(?:\d+|[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})$',
      caseSensitive: false,
    );
    return path
        .split('/')
        .map((segment) => identifier.hasMatch(segment) ? ':id' : segment)
        .join('/');
  }

  void _logApiErrorDetails(DioException error) {
    if (!kDebugMode || error.response == null) return;
    final body = error.response?.data;
    final errorCode = body is Map ? body['errorCode'] ?? body['code'] : null;
    log(
      '[API] error details path=${_redactPathIdentifiers(error.requestOptions.uri.path)} '
      'status=${error.response?.statusCode ?? 'unknown'} '
      'code=${errorCode is String ? errorCode : 'unknown'}',
      name: 'DioClient',
    );
  }

  void _logTransportError(DioException error) {
    if (!kDebugMode || error.error == null) return;

    log(
      '[API] transport failure type: ${error.error.runtimeType}',
      name: 'DioClient',
    );
  }

  Future<void> _handleSessionExpired(
    ErrorInterceptorHandler handler,
    DioException e,
  ) async {
    if (kDebugMode) {
      log('Session expired; clearing stored credentials.');
    }
    await _clearSession();
    handler.next(e);
  }

  Future<void> _clearSession() async {
    final onSessionExpired = _onSessionExpired;
    if (onSessionExpired != null) {
      await onSessionExpired();
    } else {
      await SecureStorageHelper.clearAll();
    }
  }

  // دوال الـ HTTP المشتركة
  Future<Object?> get(
    String endpoint, {
    Map<String, Object?>? queryParameters,
    bool includeTenantHeader = true,
    Duration? timeout,
  }) async {
    final response = await _dio.get<Object?>(
      endpoint,
      queryParameters: queryParameters,
      options: Options(
        connectTimeout: timeout,
        sendTimeout: timeout,
        receiveTimeout: timeout,
        extra: {'skipTenantIdHeader': !includeTenantHeader},
      ),
    );
    return response.data;
  }

  Future<Object?> post(
    String endpoint, [
    Object? body,
    bool includeTenantHeader = true,
  ]) async {
    final response = await _dio.post<Object?>(
      endpoint,
      data: body,
      options: Options(extra: {'skipTenantIdHeader': !includeTenantHeader}),
    );
    return response.data;
  }

  Future<Object?> postWithHeaders(
    String endpoint,
    Object? body, {
    required Map<String, Object?> headers,
  }) async {
    final response = await _dio.post<Object?>(
      endpoint,
      data: body,
      options: Options(headers: headers),
    );
    return response.data;
  }

  Future<Object?> put(String endpoint, Object? body) async {
    final response = await _dio.put<Object?>(endpoint, data: body);
    return response.data;
  }

  Future<Object?> delete(String endpoint, {Object? body}) async {
    final response = await _dio.delete<Object?>(endpoint, data: body);
    return response.data;
  }

  Future<Object?> postMultipart(String endpoint, FormData formData) async {
    final response = await _dio.post<Object?>(
      endpoint,
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data;
  }

  Future<Object?> putMultipart(String endpoint, FormData formData) async {
    final response = await _dio.put<Object?>(
      endpoint,
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data;
  }
}
