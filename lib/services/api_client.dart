import 'dart:convert';
import 'dart:io';

import 'package:my_flutter_app/core/constants.dart';

// Why: Custom exception class gives services and controllers a consistent error
// object containing HTTP status codes and readable server messages.
class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException({
    required this.statusCode,
    required this.message,
  });

  @override
  String toString() => 'ApiException($statusCode): $message';
}

// Why: Centralizes HTTP GET, POST, PUT, and DELETE requests for the Node.js REST
// API using Dart's built-in HttpClient so no extra HTTP dependency is required.
class ApiClient {
  final String baseUrl;
  String? _authToken;

  ApiClient({this.baseUrl = AppConstants.baseUrl});

  // Why: Stores the bearer token after login so authenticated requests include it automatically.
  void setAuthToken(String? token) {
    _authToken = token;
  }

  // Why: Builds the full URI safely by joining baseUrl and endpoint path.
  Uri _buildUri(String path, [Map<String, String>? queryParams]) {
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final uri = Uri.parse('$baseUrl$normalizedPath');
    if (queryParams == null || queryParams.isEmpty) return uri;
    return uri.replace(queryParameters: queryParams);
  }

  // Why: Executes GET requests to fetch lists or single records from the server.
  Future<dynamic> get(
    String path, {
    Map<String, String>? queryParams,
  }) {
    return _sendRequest('GET', path, queryParams: queryParams);
  }

  // Why: Executes POST requests to create resources or submit auth/payment actions.
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
  }) {
    return _sendRequest('POST', path, body: body);
  }

  // Why: Executes PUT requests to update existing products, categories, addresses, or orders.
  Future<dynamic> put(
    String path, {
    Map<String, dynamic>? body,
  }) {
    return _sendRequest('PUT', path, body: body);
  }

  // Why: Executes DELETE requests to remove items such as cart entries, products, or addresses.
  Future<dynamic> delete(String path) {
    return _sendRequest('DELETE', path);
  }

  // Why: Shared request pipeline attaches JSON/auth headers, decodes responses,
  // and converts non-2xx HTTP status codes into ApiException instances.
  Future<dynamic> _sendRequest(
    String method,
    String path, {
    Map<String, String>? queryParams,
    Map<String, dynamic>? body,
  }) async {
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 15);

    try {
      final uri = _buildUri(path, queryParams);
      final request = await client.openUrl(method, uri);

      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');

      if (_authToken != null && _authToken!.isNotEmpty) {
        request.headers.set(
          HttpHeaders.authorizationHeader,
          'Bearer $_authToken',
        );
      }

      if (body != null) {
        request.add(utf8.encode(jsonEncode(body)));
      }

      final response = await request.close();
      final rawBody = await response.transform(utf8.decoder).join();
      final decoded = rawBody.isNotEmpty ? jsonDecode(rawBody) : null;

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return decoded;
      }

      final errorMessage = decoded is Map<String, dynamic>
          ? (decoded['message'] as String? ?? 'Request failed')
          : 'Request failed with status ${response.statusCode}';

      throw ApiException(
        statusCode: response.statusCode,
        message: errorMessage,
      );
    } on ApiException {
      rethrow;
    } on SocketException catch (e) {
      throw ApiException(
        statusCode: 0,
        message: 'Network error: ${e.message}',
      );
    } on FormatException {
      throw const ApiException(
        statusCode: 0,
        message: 'Invalid JSON response from server.',
      );
    } finally {
      // Why: Always close HttpClient to prevent socket/resource leaks.
      client.close(force: true);
    }
  }
}
