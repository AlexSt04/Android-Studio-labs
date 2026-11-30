/// Erori "tehnice", aruncate in stratul Data (de ApiClient).
class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);
}

class ServerException implements Exception {
  final String message;
  final int statusCode;
  const ServerException(this.message, this.statusCode);
}
