import 'package:equatable/equatable.dart';

/// What went wrong, as seen by the domain and presentation layers.
///
/// Failures carry no user-facing text. The presentation layer maps each
/// type to a message in `AppStrings`. Because the class is sealed, a
/// `switch` over it must handle every type.
sealed class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => [];
}

/// No connection, a timeout, or the request was cut off.
final class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// The server answered with an error status.
final class ServerFailure extends Failure {
  const ServerFailure({this.statusCode});

  final int? statusCode;

  @override
  List<Object?> get props => [statusCode];
}

/// The response wasn't in the expected shape.
final class ParsingFailure extends Failure {
  const ParsingFailure();
}

/// Anything not covered above.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure();
}
