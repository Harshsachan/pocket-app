/// The contract every data source uses to talk to the server.
///
/// Data sources depend on this interface, never on Dio. Paths are relative
/// to `ApiConstants.baseUrl`; use the values in `ApiEndpoints`.
abstract interface class ApiClient {
  /// Sends a GET request and returns the decoded JSON object.
  ///
  /// Throws:
  /// - `NetworkException` when the request doesn't complete.
  /// - `ServerException` when the server returns an error status.
  /// - `ParsingException` when the body isn't a JSON object.
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  });

  /// Releases network resources. Called by DI when the app shuts down.
  void close();
}
