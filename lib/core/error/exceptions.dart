/// Exceptions thrown by the data layer (API client and data sources).
///
/// They never reach the UI: repositories convert them into `Failure`s.
sealed class AppException implements Exception {
  const AppException();
}

/// The request didn't complete: no connection, a timeout, or it was cut off.
final class NetworkException extends AppException {
  const NetworkException();
}

/// The server answered with an error status (4xx/5xx).
final class ServerException extends AppException {
  const ServerException({this.statusCode});

  final int? statusCode;
}

/// The response arrived but wasn't in the expected shape.
final class ParsingException extends AppException {
  const ParsingException();
}
