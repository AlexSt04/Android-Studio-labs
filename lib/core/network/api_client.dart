import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../error/exceptions.dart';

/// Singurul loc unde se fac cereri HTTP.
class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  // Serverul gratuit (Render) "adoarme": prima cerere poate dura ~1 minut.
  static const _timeout = Duration(seconds: 60);

  Future<dynamic> get(String url) async {
    final response = await _send(() => _client.get(Uri.parse(url)));
    return jsonDecode(utf8.decode(response.bodyBytes));
  }

  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    final response = await _send(
      () => _client.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(body),
      ),
    );
    return jsonDecode(utf8.decode(response.bodyBytes));
  }

  Future<http.Response> _send(Future<http.Response> Function() request) async {
    try {
      final response = await request().timeout(_timeout);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ServerException(
            'Server error (${response.statusCode})', response.statusCode);
      }
      return response;
    } on SocketException {
      throw const NetworkException('No internet connection.');
    } on TimeoutException {
      throw const NetworkException('The request timed out.');
    } on http.ClientException {
      throw const NetworkException('Could not reach the server.');
    }
  }
}
