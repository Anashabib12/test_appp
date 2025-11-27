import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import 'package:mime/mime.dart';
import 'package:test_app/models/base_request.dart';
import 'package:test_app/models/multipart_data.dart';
import 'package:test_app/models/refresh_token_request_model.dart';
import 'package:test_app/utils/api_exception.dart';
import 'package:test_app/utils/app_exception.dart';
import 'package:test_app/utils/enums.dart';
import 'package:test_app/utils/extensions.dart';

import 'storage_service.dart';

class ApiService {
  ApiService._();

  static ApiService? _instance;
  final storageService = StorageService();
  final String _baseUrl = BaseUrl.devUrl.url;
  static const int maintenanceCode = 503;
  static const int unauthorizedCode = 401;

  static ApiService getInstance() {
    _instance ??= ApiService._();
    return _instance!;
  }

  Future<Map<String, dynamic>> httpRequest({
    required Endpoint endpoint,
    required RequestType requestType,
    BaseRequest? requestBody,
    Map<String, String>? queryParams,
    List<String>? pathParams,
    List<MultipartData>? files,
    String? tempAccessToken,
    Duration timeout = const Duration(seconds: 30),
    bool isRetry = false,
  }) async {
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult[0] == ConnectivityResult.none) {
      throw AppException('No Internet Connection');
    }

    try {
      final String? params = queryParams?.entries
          .map(((entry) {
            return '${entry.key}=${entry.value}';
          }))
          .join('&')
          .addStringToStart('?');
      final path = pathParams != null ? '/${pathParams.join('/')}' : '';
      Uri uri = Uri.parse('$_baseUrl${endpoint.path}$path${params ?? ''}');
      late http.Response response;
      final body = requestBody != null
          ? jsonEncode(requestBody.toJson())
          : null;
      final headers = getHeaders(requestType, tempAccessToken, hasBody: body != null);
      log('URL: $uri');
      log('BODY: $body');
      log('HEADERS: $headers');
      
      switch (requestType) {
        case RequestType.get:
          response = await http.get(uri, headers: headers).timeout(timeout);
          break;
        case RequestType.post:
          response = await http.post(uri, headers: headers, body: body).timeout(timeout);
          break;
        case RequestType.put:
          response = await http.put(uri, headers: headers, body: body).timeout(timeout);
          break;
        case RequestType.patch:
          response = await http.patch(uri, headers: headers, body: body).timeout(timeout);
          break;
        case RequestType.delete:
          response = await http.delete(uri, headers: headers, body: body).timeout(timeout);
          break;
        case RequestType.multipartPost:
          response = await _sendMultipart(
            uri,
            requestBody,
            files,
            requestType,
            tempAccessToken,
            timeout,
          );
        case RequestType.multipartPatch:
          response = await _sendMultipart(
            uri,
            requestBody,
            files,
            requestType,
            tempAccessToken,
            timeout,
          );
      }

      log('RESPONSE STATUS: ${response.statusCode}');
      log('RESPONSE BODY: ${response.body}');

      // Handle maintenance
      if (response.statusCode == maintenanceCode) {
        throw AppException('Server is under maintenance. Please try again later.');
      }

      // Check if response is successful status code
      if (response.statusCode < 200 || response.statusCode >= 300) {
        try {
          final json = jsonDecode(response.body);
          
          // For 401 errors, check if user has a token
          // If no token exists, it's a login failure, not session expiry
          if (response.statusCode == unauthorizedCode) {
            final hasToken = tempAccessToken != null || 
                           Get.find<StorageService>().getAccessToken() != null;
            
            if (hasToken && !isRetry && endpoint != Endpoint.refreshToken) {
              // Try to refresh the token and retry the request
              try {
                log('Attempting to refresh token...');
                final refreshToken = Get.find<StorageService>().getRefreshToken();
                
                if (refreshToken != null && refreshToken.isNotEmpty) {
                  // Create refresh token request
                  final refreshRequest = RefreshTokenRequestModel(
                    refreshToken: refreshToken,
                  );
                  
                  // Call refresh endpoint
                  final refreshResponse = await httpRequest(
                    endpoint: Endpoint.refreshToken,
                    requestType: RequestType.post,
                    requestBody: refreshRequest,
                    isRetry: true, // Prevent infinite loop
                  );
                  
                  // Save new tokens
                  final newAccessToken = refreshResponse['accessToken'] as String?;
                  final newRefreshToken = refreshResponse['refreshToken'] as String?;
                  
                  if (newAccessToken != null) {
                    await Get.find<StorageService>().saveAccessToken(newAccessToken);
                    
                    // Only save refresh token if provided (some APIs return it, some don't)
                    if (newRefreshToken != null) {
                      await Get.find<StorageService>().saveRefreshToken(newRefreshToken);
                    }
                    
                    log('Token refreshed successfully');
                    
                    // Retry the original request with new token
                    return await httpRequest(
                      endpoint: endpoint,
                      requestType: requestType,
                      requestBody: requestBody,
                      queryParams: queryParams,
                      pathParams: pathParams,
                      files: files,
                      timeout: timeout,
                      isRetry: true,
                    );
                  }
                }
              } catch (refreshError) {
                log('Token refresh failed: $refreshError');
                // Clear storage and throw session expired
                await Get.find<StorageService>().clear();
                throw AppException('Session expired. Please login again.');
              }
              
              // If we get here, refresh token was null/empty
              throw AppException('Session expired. Please login again.');
            } else if (!hasToken) {
              // Login attempt failed - show actual error from API
              throw ApiException(
                json['status'] ?? 'error',
                json['message'] ?? 'Invalid credentials',
              );
            } else {
              // This was a retry or refresh endpoint itself failed
              throw AppException('Session expired. Please login again.');
            }
          }
          
          // For other error status codes, throw the API error
          throw ApiException(
            json['status'] ?? 'error',
            json['message'] ?? 'Something went wrong!',
          );
        } catch (e) {
          if (e is ApiException || e is AppException) rethrow;
          throw AppException('HTTP Error: ${response.statusCode}');
        }
      }

      final String jsonString = response.body;
      final json = jsonDecode(jsonString);
      
      // Handle both response formats:
      // Format 1: {"status": "success", ...}
      // Format 2: {"success": true, ...}
      final bool isSuccess = (json['status'] == 'success') || 
                             (json['success'] == true);
      
      if (!isSuccess) {
        throw ApiException(
          json['status']?.toString() ?? 'failure',
          json['message'] ?? 'Something went wrong!',
        );
      }

      return json;
    } on SocketException catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException('Server unreachable. Check your connection.');
    } on TimeoutException catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException('Request timeout. Please try again.');
    } on FormatException catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException('Invalid response format from server.');
    } catch (e) {
      rethrow;
    }
  }

  Future<http.Response> _sendMultipart(
    Uri uri,
    BaseRequest? requestBody,
    List<MultipartData>? files,
    RequestType requestType,
    String? accessToken,
    Duration timeout,
  ) async {
    final request = http.MultipartRequest(requestType.method, uri);

    if (requestBody != null) {
      final Map<String, String> json = requestBody.toJson().cast();
      request.fields.addAll(json);
    }

    if (files != null) {
      for (var multiPartData in files) {
        final String? mimeType = lookupMimeType(multiPartData.file.path);
        log('MIME: $mimeType');
        final http.MultipartFile file = await http.MultipartFile.fromPath(
          multiPartData.fieldName,
          multiPartData.file.path,
          filename: multiPartData.file.name,
          contentType: mimeType != null ? MediaType.parse(mimeType) : null,
        );
        request.files.add(file);
      }
    }

    // For multipart, only add Authorization and Accept headers
    final authToken = accessToken ?? Get.find<StorageService>().getAccessToken();
    request.headers.addAll({
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authToken ?? ""}',
    });

    final stream = await request.send().timeout(timeout);
    final http.Response response = await http.Response.fromStream(stream);
    return response;
  }

  Future<Uint8List?> download(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      return null;
    }
    return response.bodyBytes;
  }

  Map<String, String> getHeaders(
    RequestType requestType, 
    String? token, 
    {bool hasBody = true}
  ) {
    final authToken = token ?? Get.find<StorageService>().getAccessToken();
    // Don't set Content-Type for multipart, http package handles it with boundary
    // Don't set Content-Type when there's no body
    return {
      if (requestType != RequestType.multipartPost &&
          requestType != RequestType.multipartPatch &&
          hasBody)
        'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authToken ?? ""}',
    };
  }
}
