/// Erori "pe intelesul utilizatorului", folosite in Domain si Presentation.
abstract class Failure implements Exception {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection. Check your network and try again.']);
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'The server returned an error.']);
}

class ParsingFailure extends Failure {
  const ParsingFailure([super.message = 'The data received has an unexpected format.']);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong. Please try again.']);
}
